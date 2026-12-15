# ZABDB Database Structure

MS SQL Server database for the ZAB ERP web application.

## Files

| File | Description |
|------|-------------|
| `schema.sql` | Full `CREATE TABLE` scripts for all 284 tables (ready to run) |
| `columns.csv` | All columns with data types, nullability, identity flags |
| `constraints.csv` | Primary keys and foreign keys |
| `views.csv` | All database views with definitions |
| `stored_procedures.csv` | All stored procedures with definitions |

## How to restore

1. Create a new database: `CREATE DATABASE zabdb;`
2. Run `schema.sql` to create all tables and primary keys
3. Refer to `constraints.csv` for foreign key relationships

## Connection

- Driver: `com.microsoft.sqlserver.jdbc.SQLServerDriver`
- JNDI: `jdbc/zabdb`
- Default DB name: `zabdb`
