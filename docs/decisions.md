## 001 - Use Alpaca as the options data source (2026-12-01)
**Decision:** Pull options data from Alpaca's free API.
**Why:** Free with more generous request limits vs alternatives. Able to get all desired data for US options.

## 002 - Store daily snapshots and date each value by the source (2026-12-02)
**Decision:** Save one open interest record per contract per day, dated with the `open_interest_date` returned by the API, not the date the pipeline ran.
**Why:** The API only returns current values, so the pipeline must build history itself. Open interest is published with a 1-2 day delay, so the run date would mislabel the data.
**Consequences:** The pipeline must run every trading day; missed days can't be recovered. Re-running before Alpaca updates returns the same date, so loads must not create duplicates.