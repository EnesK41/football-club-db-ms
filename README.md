# Football Club DBMS

A PostgreSQL database project for managing a professional football club.

The system stores information about players, coaches, staff, teams, matches, training sessions, injuries, medical treatments, transfers, sponsors, tickets, and ticket sales.

## Project Overview

This repository is organized as a small PostgreSQL demo application. The core schema defines the tables and relationships, the views expose read-only reporting layers, and the triggers enforce business rules such as ticket capacity, injury status changes, and attendance restrictions.

## SQL Files

The main SQL scripts are meant to be run in this order:

1. `sql/schema.sql` creates and resets the database tables.
2. `sql/views.sql` defines reporting views for player, match, injury, attendance, and ticket data.
3. `sql/triggers.sql` defines trigger functions and trigger bindings for business rules.
4. `sql/roles_privileges.sql` creates database roles and grants permissions.
5. `sql/sample_data.sql` loads demo data for teams, people, matches, sessions, injuries, and tickets.
6. `sql/required_queries.sql` contains the report queries used to demonstrate the schema and views.
7. `sql/transactions.sql` shows transaction examples for ticket sales, injury recovery, and attendance inserts.

## Validation And Demo Tests

The following files are local test helpers used during development and demo validation:

- `sql/edge_case_tests.sql`
- `sql/detailed_edge_case_tests.sql`
- `sql/edge_cases_final.sql`

These files are useful for verifying behavior under failure cases such as over-selling tickets, marking injured players as present, and violating check constraints. They are not required for the normal project setup.

## What The Demo Covers

- Queries: player lists, team reports, stadium and match joins, injury summaries, attendance summaries, and ticket sales reports.
- Views: reusable reporting layers that simplify demo queries.
- Triggers: automatic ticket sold count updates, injury status changes, and attendance protection for injured players.
- Transactions: atomic examples that show how insert and update operations behave when wrapped in a transaction block.
- Roles and privileges: database access control for admin, coach, medical, ticket, and report users.
