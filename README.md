# Karting Center Data Warehouse

A data warehouse for analysing the business performance of a karting center: from an operational Oracle database, through ETL, to a dimensional model, analytical SQL and visual reports.

Built as a seminar project for the course *Software Engineering for Database Systems* at the Faculty of Sciences, University of Novi Sad.

## What it answers

- Who are the top 10 drivers by fastest lap?
- How does revenue move month to month, and cumulatively?
- Which ride-plan price categories are the most popular each month?
- How are instructor hours distributed across licence types?
- Is race participation growing or declining?

## Tech stack

| Layer | Technology |
|---|---|
| Source (OLTP) and warehouse (OLAP) | Oracle Database |
| ETL | Pentaho Data Integration (Spoon/Kettle) |
| Reporting | Pentaho Report Designer |
| Analytics | Oracle SQL with window functions |

## Data model

**Source system:** a 14-table relational model covering drivers, instructors, races, laps, ride sessions and payments.

![OLTP model](docs/images/oltp-model.png)

**Warehouse:** a galaxy schema (fact constellation) in which fact tables share common dimensions.

![OLAP schema](docs/images/olap-schema.png)

| Fact table | Grain | Measures |
|---|---|---|
| `DW_FACT_PAYMENT` | Payments per driver, ride plan, date and payment method | amount |
| `FACT_RACE_PARTICIPATION` | One driver in one race | position, laps driven, best and average lap time, points |
| `FACT_INSTRUCTOR_USAGE` | Instructor per day | hours worked, sessions, clients |
| `FACT_WEEKLY_RIDE_SUMMARY` | Ride plan per day | sessions, drivers, duration, revenue |

Dimensions: driver, instructor, licence type, payment method, race event, ride plan, time.

## ETL

Each transformation extracts from the source schema, derives attributes (such as driver age, salary category, price category and a weekend-race flag), resolves surrogate keys through lookups and loads the target table.

![Payment fact transformation](docs/images/etl-fact-payment.png)

## Sample results

**Monthly revenue**

![Monthly revenue](docs/images/monthly-revenue.png)

**Sessions by price category**

![Sessions by price category](docs/images/sessions-by-price-category.png)

## Repository structure

```
├── docs/             Full project report (Serbian) and images
├── etl/
│   ├── dimensions/   Transformations that load dimension tables
│   └── facts/        Transformations that load fact tables
├── reports/          Pentaho report designs (.prpt)
└── sql/              Analytical queries
```

## Running it

The repository does not include the table-creation scripts or the source data; the models above and the report in `docs/` describe them.

1. Create the source and warehouse schemas in Oracle.
2. In Pentaho Data Integration, define the database connections `SEDS_KART2` (source), `DW_SEDS_KART` and `DW_SEDS_KART2` (warehouse).
3. Load the payment-method and time dimensions with SQL, as described in the report.
4. Run `etl/dimensions/`, starting with `dim_licence_type.ktr`, then run `etl/facts/`.
5. Run the queries in `sql/`, or open `reports/` in Pentaho Report Designer. The reports expect Oracle at `localhost:1521/XEPDB1`; enter your own credentials, as the password was removed.

## Data

Driver names, birth dates and genders come from the [Olympic Athletes Dataset](https://www.kaggle.com/datasets/ashyou09/olympics-athletes-dataset-18962024) on Kaggle. The remaining data was generated with Mockaroo.

## Author

Vukašin Zlatković
