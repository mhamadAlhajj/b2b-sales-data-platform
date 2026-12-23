# B2B Sales Data Modeling (PostgreSQL, dbt)

An end-to-end data engineering project that turns a messy Excel export of B2B sales
data into a documented, tested, and reproducible analytics platform.

## What it does
1. **Ingest:** Python (pandas, SQLAlchemy) loads every Excel sheet unchanged into the
   `raw` schema of a PostgreSQL database.
2. **Understand:** the data is profiled, and an ERD (conceptual and logical) documents
   the entities and relationships.
3. **Clean and normalize:** dbt builds a trusted, normalized `core` schema, with
   data quality tests and a quarantine for rejected records.
4. **Model for analytics:** dbt builds a star schema (facts and dimensions) in the
   `dwh` schema.
5. **Answer questions:** SQL queries on top of `dwh` answer the business questions
   (sales vs targets, profitability, delivery speed, payments, marketing, stock, and more).
   They are in `normalization/models/QA/` (see its README).
6. **Release:** the result is promoted from development to production.

## Project structure
```text
.
├── compose.yaml              # development and production PostgreSQL servers
├── dataset/                  # source Excel file
├── docker-postgres-init/     # database init script
├── notebook files/           # step-by-step notebooks
├── normalization/            # dbt project: core models, quarantine models, tests
├── scripts/
│   ├── python/               # migration runner, loaders
│   └── SQL/migrations/       # numbered SQL migrations (V001__*.sql, ...)
├── test/                     # database checks
├── .env.example
├── requirements.txt
└── README.md
```

## Prerequisites
- Python 3.14
- Docker (PostgreSQL 18 image)

## Setup
1. Create and activate a virtual environment:
   ```bash
   python -m venv .venv
   .venv\Scripts\activate
   ```
2. Install the dependencies:
   ```bash
   pip install -r requirements.txt
   ```
3. Copy `.env.example` to `.env` and fill in the values.

## How to run
Run from the project root.

### 1. Start the databases
```bash
docker compose up -d postgres_dev     # development database
docker compose up -d postgres_prod    # production database
```
The ports and credentials come from `.env` (`POSTGRES_*_DEV` and `POSTGRES_*_PROD`).
The dbt profile expects dev on port 5433 and prod on port 5434.

### 2. Run on development (default)
```bash
python scripts/python/migrate.py
python scripts/python/load_raw.py
cd normalization
dbt deps
dbt run
dbt test
```

### 3. Run on production
Production is read-only, so a release has these steps.

**Step 1: turn read-only off.** Run it in PowerShell from any folder. The SQL is sent to the prod container, so you do not type the database name:
```powershell
"select format('ALTER DATABASE %I SET default_transaction_read_only = off', current_database()) \gexec" | docker exec -i dm-pg-prod sh -c 'psql -U $POSTGRES_USER -d $POSTGRES_DB'
```
It only applies to new connections, so start the scripts after this step. To check the current value:
```powershell
docker exec dm-pg-prod sh -c 'psql -U $POSTGRES_USER -d $POSTGRES_DB -Atc "show default_transaction_read_only;"'
```

**Step 2: run on prod.** The scripts use dev unless `APP_ENV=prod` is set. Set it in the terminal only for the release, and do not put it in `.env`.
```powershell
$env:APP_ENV="prod"       # PowerShell. On bash: export APP_ENV=prod
python scripts/python/migrate.py
python scripts/python/load_raw.py
cd normalization
dbt run --target prod
dbt test --target prod
```
Each script prints which database it connects to.

**Step 3: check the results.** Raw rows should equal core rows plus quarantine rows, and `dbt test` should pass.

**Step 4: turn read-only on again.** Run the command from step 1 with `on` instead of `off`. Then close the terminal (or run `Remove-Item Env:APP_ENV`) so a later run does not hit prod.

## Architecture
Excel -> `raw` -> `core` -> `dwh`

| Schema | Purpose | Built by |
|---|---|---|
| raw | Source data exactly as received | Python loader |
| core | Cleaned, normalized, trusted data | dbt |
| dwh | Star schema for analytics | dbt |
| audit | Migration tracking and run logs | SQL migrations and the pipeline runner |

## Data quality
- Each `core` model has a matching quarantine view when rows can be rejected. The quarantine view holds the rows the core model drops, with a `quarantine_reason` column. Raw rows always equal core rows plus quarantine rows.
- dbt data tests check keys and relationships, and dbt unit tests (`normalization/tests/unit_tests.yml`) check the model logic on mock rows.
- See [normalization/README.md](normalization/README.md) for details and commands.

## Engineering practices
- Two PostgreSQL servers in Docker: development and production.
- Production is protected (read-only) until the release. `docker-postgres-init/01-init.sh` sets the database to read-only and creates a reader user (`SELECT` only) for read-only access.
- The init script runs only when the prod volume is created for the first time. If the volume already exists, remove it (`docker volume rm`) and start prod again, or the read-only setting and the reader user will be missing.
- `APP_ENV` (`dev` by default, or `prod`) chooses which database the Python scripts use.
- SQL migrations create the schemas and the `audit` tables. The loader creates the `raw` tables.
- `core` and `dwh` are built only by dbt, with tests and generated documentation.
- Secrets are never committed to Git.