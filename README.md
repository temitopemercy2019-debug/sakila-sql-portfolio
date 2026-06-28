# Sakila SQL Portfolio Project

## Overview
A set of SQL queries answering real business-style questions using the
Sakila sample database (a fictional DVD rental store with films,
customers, rentals, and payments). Built as a hands-on project to
practice translating plain-English questions into SQL, with a focus on
multi-table joins.

## Tools Used
MySQL 8.0, MySQL Workbench

## Questions & Findings

1. **List all customers' names and emails, ordered by last name**
   Basic filtering and sorting across the `customer` table.

2. **Films with a rental rate above $3**
   Filters the `film` table by `rental_rate`.

3. **Total number of customers**
   599 customers total.

4. **Distinct countries customers' addresses are in**
   109 distinct countries. Required joining `address` → `city` →
   `country` to trace each customer's location back to a country.

5. **Top 5 longest films by length**
   Sorted and limited results to find the longest runtimes.

6. **Number of films per category**
   16 categories total, ranging from 51 to 74 films each. Joined
   `film` → `film_category` → `category` and grouped by category name.

7. **Customers who live in Canada**
   Same join pattern as Q4 (`customer` → `address` → `city` →
   `country`), filtered to one specific country.

8. **Average rental rate across all films**
   2.98 — used `AVG()` as an aggregate across the whole `film` table.

## What I Learned
Multi-table joins were the hardest part to really understand — not just
the syntax, but *why* you match column names across tables to walk from
one table to another. Working through the customer → address → city →
country chain slowly, one join at a time, is what made it click. I also
ran into small but important details along the way — table aliases
can't contain spaces, `WHERE` filters rows before grouping while
`HAVING` filters after, and `GROUP BY` only controls how rows are
bucketed, not what actually shows up in the results (that's the job of
`SELECT`).

## Files
- `Sakila_Portfolio_Final_Project.sql` — all 8 queries, commented and
  in order
- `README.md` — this file
