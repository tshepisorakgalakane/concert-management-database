# Project Contribution and Implementation Notes

## Project context

The Concert Management Database was completed as a collaborative academic project. The database models information associated with a concert, including venues, paramedic teams, stages, artists, security teams, stalls, attendees, tickets and stall purchases.

## Individual contribution

The contributor's main responsibility was the SQL implementation. This included writing and executing SQL statements to create the database tables and demonstrate database operations during the project presentation.

The contributor specifically reports working on:

- Creating the database tables.
- Defining primary keys and foreign-key constraints.
- Inserting sample records.
- Retrieving records with SELECT statements.
- Updating existing records.
- Deleting records.
- Combining related records using INNER JOIN queries.
- Executing and demonstrating the SQL operations during the presentation.

Other group members contributed to other project deliverables, including ERD development and database normalization. The repository therefore distinguishes the contributor's SQL implementation work from the wider collaborative project.

## Files and provenance

- `sql/00_original_schema_from_presentation.sql` preserves the original table definitions supplied by the contributor after the original database environment became unavailable.
- `sql/01_create_tables.sql` is the refined Oracle implementation currently maintained in this repository. It includes design changes beyond the supplied academic schema.
- `sql/02_insert_sample_data.sql` contains demonstration records recreated for this repository. These are not represented as the original presentation data.
- `sql/03_reporting_queries.sql` contains representative reporting queries maintained for the refined Oracle implementation. They are not represented as a verbatim copy of the original presentation queries.

## Accuracy statement

The contributor confirms that the original SQL implementation was executed and demonstrated during the academic presentation. The original database environment and complete original query files are no longer available. Where exact original query text or sample records could not be recovered, repository examples are labelled as recreated demonstration material.
