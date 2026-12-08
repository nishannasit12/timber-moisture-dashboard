# Timber moisture monitor (Vercel site)

Public, read-only dashboard for the CLT board experiment (master's thesis, Aarhus University).

- **Static site**: `index.html` + `vendor/d3.min.js`. No build step on Vercel ("Other" framework preset, output directory = repo root).
- **Data**: the page calls the Supabase function `web_dataset(p_name)` over REST
  (`POST /rest/v1/rpc/web_dataset`) with the project's *publishable* key. That key is public by design:
  the anon role can execute only `web_dataset`, which runs a fixed list of read-only queries stored in the
  table `web_query`; all tables have row-level security with no anon policies, so nothing else is readable.
- **Datasets**: readings, kpi_daily, sensors, thresholds, events, boards_now, weather_hourly, hourly_profile,
  schedule_status, mould_series, mould_now, bim_elements, bim_positions. Change a query by editing its row in `web_query`.
- **Refresh**: data reloads every 5 minutes while the tab is visible, or with the Refresh button.
- **Editing**: change `src/*.html`, run `./build.sh`, commit. Vercel redeploys on every push.
