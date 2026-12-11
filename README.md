# SMM Agency Database

A PostgreSQL database for a small social media marketing agency. It stores employees, clients, campaigns, the posts published for them, and the invoices sent to clients.

Built as a SQL practice project. All names and numbers are fictional.

## Tables

| Table | What it stores |
|---|---|
| employees | Agency staff, their job title, salary and manager |
| clients | Customers, their monthly fee and their account manager |
| campaigns | Marketing campaigns for each client |
| campaign_team | Which employees work on which campaign, and for how many hours |
| posts | Social media posts, their platform, author and engagement |
| invoices | Monthly invoices sent to clients |

## Diagram

```mermaid
erDiagram
  employees ||--o{ employees : manages
  employees ||--o{ clients : account_manager
  clients ||--o{ campaigns : has
  clients ||--o{ invoices : billed
  campaigns ||--o{ campaign_team : staffed_by
  employees ||--o{ campaign_team : works_on
  campaigns ||--o{ posts : contains
  employees ||--o{ posts : writes
```

## Concepts used

- Primary keys and foreign keys
- Constraints: NOT NULL, UNIQUE, CHECK, DEFAULT
- A self-reference (employees have managers)
- A many-to-many link table (campaign_team)
- JOIN, GROUP BY, WHERE, ORDER BY and aggregate functions

## How to run

Use any PostgreSQL database (for example a free one on neon.tech) and run the files in this order:

1. `setup.sql` creates the tables and inserts the data
2. `queries.sql` has example queries to try

Run `setup.sql` on an empty database, and only once.

## Example query

Total engagement per client:

```sql
SELECT c.company_name, SUM(p.likes + p.comments + p.shares) AS engagement
FROM clients c
JOIN campaigns ca ON ca.client_id = c.client_id
JOIN posts p ON p.campaign_id = ca.campaign_id
GROUP BY c.company_name
ORDER BY engagement DESC;
```
