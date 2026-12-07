# Concert Management Database

A relational database project for organising the core operations of a concert event. The database models venue information, stages, artists, event personnel, attendees, tickets, stalls and stall purchases.

## Project overview

The Concert Management Database demonstrates relational database concepts through structured tables, keys, constraints and SQL queries. The project was completed collaboratively as an academic assignment.

## Database structure

The database contains nine core entities:

| Table | Description |
|---|---|
| `VENUE` | Stores concert venue details. |
| `PARAMEDIC_TEAM` | Stores medical response team information and venue assignments. |
| `STAGE` | Stores stages associated with a venue. |
| `ARTIST` | Stores performer details and stage assignments. |
| `SECURITY_TEAM` | Stores security team information and operational assignments. |
| `STALL` | Stores food, beverage and merchandise stall details. |
| `ATTENDEE` | Stores attendee information. |
| `TICKET` | Stores ticket details and attendee allocations. |
| `STALL_PURCHASE` | Records purchases made by attendees at stalls. |

## Repository structure

```text
concert-management-database/
├── README.md
├── .gitignore
├── sql/
│   ├── 00_original_schema_from_presentation.sql
│   ├── 01_create_tables.sql
│   ├── 02_insert_sample_data.sql
│   └── 03_reporting_queries.sql
└── documentation/
    ├── database-overview.md
    ├── relationships.md
    └── project-contribution.md
```

## SQL implementations

This repository keeps two related versions of the schema visible:

- **Original academic schema:** `sql/00_original_schema_from_presentation.sql` preserves the table definitions supplied by the contributor from the academic presentation.
- **Refined Oracle implementation:** `sql/01_create_tables.sql` is the improved Oracle-oriented version already maintained in this repository. It includes additional constraints, indexes and design refinements.

The two scripts represent different stages of the project and should not be run together in the same schema because they create overlapping entities with different definitions.

## Running the refined Oracle implementation

To run the current refined implementation:

1. Open Oracle SQL Developer and connect to an empty Oracle Database schema.
2. Execute `sql/01_create_tables.sql`.
3. Execute `sql/02_insert_sample_data.sql`.
4. Execute individual queries from `sql/03_reporting_queries.sql`.

Run the scripts in that order. The sample records are demonstration data with placeholder contact details.

## Individual contribution

This was a collaborative academic project. The contributor's main responsibility was SQL implementation and execution: creating tables, defining keys and relationships, inserting records, retrieving data, updating and deleting records, and demonstrating INNER JOIN queries during the presentation.

Other group members contributed to areas including ERD development and normalization. More detail is available in [Project Contribution and Implementation Notes](documentation/project-contribution.md).

## Technologies

- Oracle Database
- Oracle SQL
- SQL Developer
- Git and GitHub

## Project accuracy

The contributor confirms that the original SQL work was executed and demonstrated during the academic presentation. The original database environment and complete original query files are no longer available. Recreated sample records and representative queries are identified as demonstration material rather than the exact original presentation data.
