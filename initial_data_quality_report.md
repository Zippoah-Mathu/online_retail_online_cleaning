# Initial Data Quality Findings

The initial local inspection of the uploaded CSV reported:
- 1,067,371 rows
- 8 columns
- 4,382 missing Description values
- 243,007 missing Customer ID values
- 34,335 exact duplicate rows
- 22,950 negative-quantity rows
- 6,202 zero-price rows
- 5 negative-price rows

Re-run the SQL checks in BigQuery and replace these with the actual imported-table results if they differ. Do not assume import results match the local inspection.

## Decisions
- Preserve the raw table.
- Investigate returns and cancellations rather than automatically deleting them.
- Treat Customer ID as an identifier.
- Retain unusual prices until a documented business rule is approved.
