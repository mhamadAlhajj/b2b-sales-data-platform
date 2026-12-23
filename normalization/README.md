# Normalization (dbt project)

Builds the normalized `core` tables from the `raw` schema, a quarantine view for every
model that rejects rows, the star schema (`dwh`) on top of `core`, and the QA queries that
answer business questions from `dwh`.

## Layout
```text
normalization/
├── models/
│   ├── core/            # normalized tables (one .sql per table) + core.yml, schema.yml
│   ├── quarantine/      # rows rejected by the matching core model
│   ├── dwh/             # star schema: dim_*, fact_* and bridge_* models + dwh.yml tests
│   └── QA/              # Q1-Q11 business questions answered from dwh (see QA/README.md)
├── tests/
│   └── unit_tests.yml   # dbt unit tests (mock input rows, no real data needed)
├── macros/
├── packages.yml         # dbt_utils
└── dbt_project.yml
```

## Conventions
- **Sources:** raw tables are declared in `models/core/schema.yml` (source `raw`). All raw columns are text, so numeric and date comparisons need an explicit `cast`.
- **Core and quarantine are complements.** Both use the same query and the same joins, with opposite conditions, so `raw rows = core rows + quarantine rows`. Lookups use `left join`, and a row whose parent or lookup is not found goes to quarantine instead of disappearing.
- **Quarantine reason:** every quarantine model has a `quarantine_reason` column. Several reasons for one row are joined in one sentence with `concat_ws('; ', ...)`, for example `Brand not found; UnitPrice is null`.
- **Surrogate keys:** `dbt_utils.generate_surrogate_key`, built from the cleaned values (lowercased, trimmed).
- **Tests:** keys and relationships are tested in `models/core/core.yml` and `models/dwh/dwh.yml`. Source checks in `schema.yml` use `warn` severity.
- **Where things are built:** core models go to `raw_core` (tables). Quarantine, `dwh` and QA models are views in `raw`.
- Some tables have no quarantine model on purpose (`address`, `city`, `campaign_skus`, `customer_contacts`, `customer_language`, `customer_ship_mode`, `customer_phone`).

## Commands
Run from this folder:
```bash
dbt deps                          # install dbt_utils
dbt run                           # build core, quarantine, dwh and QA models
dbt test                          # data tests and unit tests
dbt run --target prod             # same commands on production (see the root README)
dbt test --select test_type:unit  # unit tests only
dbt run --select order_line_items order_line_items_quarantine
```

## Unit tests
`tests/unit_tests.yml` checks the logic with fake input rows:
- **Unique:** `product_brand` collapses "Nike" and "nike" into one brand.
- **Orphan key:** `order_line_items_quarantine` catches a line whose product does not exist (`Product not found`).
- **Duplicate:** `contact` returns one row for a contact shared by two customers.

## Checking row counts
For each raw table, compare `count(raw)` with `count(core) + count(quarantine)`. The difference should be 0. Tables that are unpivoted (`inventory`, 12 rows per raw row), unnested (`campaign_skus`) or merged from several raw tables (`order`) need an adjusted raw count.
