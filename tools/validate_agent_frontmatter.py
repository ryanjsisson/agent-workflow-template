import argparse
import pathlib
import sys

import yaml


def parse_frontmatter(text: str, path: pathlib.Path) -> dict:
    if not text.lstrip().startswith("---"):
        raise ValueError(f"{path}: missing YAML frontmatter start")

    parts = text.split("---", 2)
    if len(parts) < 3:
        raise ValueError(f"{path}: invalid YAML frontmatter separators")

    frontmatter_raw = parts[1]

    if "\t" in frontmatter_raw:
        raise ValueError(f"{path}: frontmatter contains tab characters; YAML must be spaces-only")

    data = yaml.safe_load(frontmatter_raw)
    if not isinstance(data, dict):
        raise ValueError(f"{path}: frontmatter must parse to a mapping")

    return data


def main() -> int:
    parser = argparse.ArgumentParser(description="Validate .agent.md YAML frontmatter")
    parser.add_argument("agents_dir", type=pathlib.Path, help="Directory containing *.agent.md")
    args = parser.parse_args()

    agents_dir: pathlib.Path = args.agents_dir
    if not agents_dir.exists():
        print(f"ERROR: {agents_dir} does not exist", file=sys.stderr)
        return 2

    agent_files = sorted(agents_dir.glob("*.agent.md"))
    if not agent_files:
        print(f"ERROR: no *.agent.md files found in {agents_dir}", file=sys.stderr)
        return 2

    errors: list[str] = []

    for path in agent_files:
        try:
            text = path.read_text(encoding="utf-8")
            data = parse_frontmatter(text, path)

            # minimal sanity checks
            if "name" not in data or not str(data["name"]).strip():
                errors.append(f"{path}: missing/empty 'name'")
            if "description" not in data or not str(data["description"]).strip():
                errors.append(f"{path}: missing/empty 'description'")

            # if handoffs exist, ensure required keys
            handoffs = data.get("handoffs")
            if handoffs is not None:
                if not isinstance(handoffs, list):
                    errors.append(f"{path}: 'handoffs' must be a list")
                else:
                    for i, h in enumerate(handoffs):
                        if not isinstance(h, dict):
                            errors.append(f"{path}: handoffs[{i}] must be a mapping")
                            continue
                        if not h.get("label"):
                            errors.append(f"{path}: handoffs[{i}] missing 'label'")
                        if not h.get("agent"):
                            errors.append(f"{path}: handoffs[{i}] missing 'agent'")

        except Exception as e:  # noqa: BLE001
            errors.append(str(e))

    if errors:
        print("VALIDATION FAILED:", file=sys.stderr)
        for e in errors:
            print(f"- {e}", file=sys.stderr)
        return 1

    print(f"OK: validated {len(agent_files)} agent files")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
