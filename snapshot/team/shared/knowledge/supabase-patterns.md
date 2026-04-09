# Supabase Patterns

Patterns used in this project for Supabase and PostgreSQL.

## RLS Pattern

Every user-data table follows this pattern:

```sql
alter table <table_name> enable row level security;

drop policy if exists "users_own_<table_name>" on <table_name>;
create policy "users_own_<table_name>"
  on <table_name> for all
  using (user_id = auth.uid())
  with check (user_id = auth.uid());
```

- `using` controls which existing rows a user can see, update, or delete
- `with check` controls which rows a user can insert or update into
- Both should compare the row's `user_id` to `auth.uid()`
- User-owned truth tables should follow this pattern consistently

## Upsert Pattern (Python)

Using the Supabase Python client:

```python
sb.table('watchlist_targets').upsert({
    'user_id': uid,
    'trader_id': tid,
    'ticker': symbol,
    'direction': 'above',
    'target_price': 100.0,
    'updated_at': datetime.now(timezone.utc).isoformat(),
}, on_conflict='user_id,trader_id,ticker,direction').execute()
```

- `on_conflict` names the unique constraint columns as a comma-separated string
- The upsert replaces the matching row if it exists and inserts if it does not

## Range-Replacement Pattern (Trades)

Trades are not upserted by field fingerprint. Instead:

1. Determine the account and date range covered by the import
2. Delete existing `trades` rows matching `(broker_account_id, trade_date)` within that range
3. Insert all imported rows fresh
4. Record the import in `trade_imports`

This preserves legitimate duplicate-looking trades and keeps history outside the window intact.

## Source-Row Identity Pattern (Lots)

Lots are identified by their position in the source upload, not by field values:

```sql
unique (source_lots_raw_id, source_row_ordinal)
```

- `source_lots_raw_id` links back to the raw upload in `lots_raw`
- `source_row_ordinal` is the row's position in the source data
- This allows duplicate-looking lots to coexist safely

## Same-Day Replace Pattern (Lots)

When the user uploads lots again on the same day:

1. Insert a new `lots_raw` row; raw uploads are always appended
2. Delete existing `lots` rows for the affected `(trader_id, lot_day, broker_account_id)` scope
3. Insert fresh normalized lots from the new upload
4. Upsert the `lots_daily_snapshots` row for `(user_id, trader_id, broker, lot_day)`

## Broker Account Find-or-Create

Both lots and trades imports need to find or create `broker_accounts` rows:

1. Hash the raw account number to get `account_hash`
2. Look up `(user_id, broker, account_hash)`
3. If it exists, use it; if not, create it with `account_mask` derived from the raw number
4. This logic must be identical in both import paths

## What Stays Out of Durable Tables

These values are fast-stale and should not be stored in `lots`, `lots_daily_snapshots`, or any V2 truth table:

- `current_value`
- `gain_or_loss`
- `gain_or_loss_pct`
- Current market price
- Analyst ratings snapshots

These belong in frontend cache, server memory, or a dedicated cache layer.

## Guard Pattern For Optional Auth

Some routes do not require `@login_required`. Guard Supabase writes explicitly:

```python
sb = _get_supabase()
uid = current_user_id()
if sb and uid:
    try:
        sb.table('watchlist_targets').upsert({...}).execute()
    except Exception as exc:
        logger.warning('watchlist upsert failed', extra={'error': str(exc)})
```

Use this pattern sparingly. For private user data, authenticated routes are still preferred.
