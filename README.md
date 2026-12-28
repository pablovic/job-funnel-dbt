# Job Funnel in dbt

A dbt project that turns raw job postings into a small, tested star schema for analyzing the data job market: which roles are posted, which skills they mention and which market sets the pay.

The postings are real. A separate pipeline collects them into Postgres; this project does everything after that.

**Docs and lineage:** https://pablovic.github.io/job-funnel-dbt/

**Stack:** dbt Core · Postgres (Neon) · GitHub Actions

**Dashboard:** https://pablovic.github.io/job-funnel-dbt/dashboard/?v=2

## Check against a reference

The project replaces logic that used to live inside a dashboard's queries. To prove nothing changed, I rebuilt the dashboard's numbers from the dbt models and compared them.

| Check | Result |
|---|---|
| Family table: 7 job families × 8 measures | **56 of 56 values match** |
| Skill counts | **33 of 33 skills match** |
| Analytics engineer list | **49 of 49 rows match** |

The query for the first check is in [`dashboard_families.sql`](job_funnel/analyses/dashboard_families.sql).

## How it is built

| Layer | What it does |
|---|---|
| **Staging** (5 views) | Renames and cleans one source table each |
| **Seeds** (2) | Title family rules and skill patterns, kept as data |
| **Intermediate** (3) | Applies the rules: title family, skill mentions, pay market |
| **Marts** (3 tables) | The star schema that people query |

### Marts

| Model | One row per |
|---|---|
| `dim_postings` | job posting |
| `fct_applications` | application, with one date column per stage |
| `fct_posting_skills` | posting and skill it mentions |

## Decisions

- **Pattern lists live in seeds; combined conditions live in SQL.** Title families and skills are one pattern per row, so changing one is a one-line edit to a CSV. Pay market combines several columns in a fixed order, so it stays in a tested `CASE`.
- **`fct_applications` is an accumulating snapshot.** Each application has one row, so the time between stages is a simple subtraction.
- **A response means a real answer.** `first_response_at` ignores automatic acknowledgments, ghosting and withdrawals.
- **Impossible pay becomes null.** When a posting's minimum is above its maximum, the marts don't guess which one is right.

## Quality

- 85 data tests, run with every `dbt build`.
- Every pull request builds the whole project on a separate database branch. `main` only accepts a merge when that build passes.
- One test warns on purpose: a posting was published with a minimum pay above its maximum. The error is in the source, so it stays visible instead of being hidden.

## Limits

- Skills are found with regex patterns, so a mention is not always a requirement.
- Pay market is inferred from the posting's location, pay currency and language. When they aren't clear, the value is `unknown`.
- The source database is private, so the project can be read here but not run without access.



