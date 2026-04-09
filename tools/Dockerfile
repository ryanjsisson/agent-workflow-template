FROM python:3.13-slim

WORKDIR /work

# Minimal deps for validation tooling
RUN pip install --no-cache-dir pyyaml

CMD ["python", "-c", "print('agent-workflow-template container ready')"]
