
# sub&nested.sql — Explanation

This repository contains a single SQL script, `sub&nested.sql`, which demonstrates creating a small student/departments schema, inserting sample data, and several examples of subqueries (including correlated and derived-table subqueries).

## Overview

- Creates a database named `TASK6` and sets it as the current database.
- Defines two tables: `Departments` (parent) and `Students` (child), with a foreign key from `Students.dept_id` to `Departments.dept_id`.
- Inserts sample rows into both tables (departments inserted before students to satisfy the foreign key).
- Runs several SELECT queries that demonstrate different subquery patterns: scalar subquery, subquery with `=`, `IN`, correlated subquery, and subquery in the `FROM` clause (derived table).

## Schema and data

- `Departments` table
  - Columns: `dept_id` (INT, primary key), `dept_name` (VARCHAR(50))

- `Students` table
  - Columns: `student_id` (INT, primary key), `name` (VARCHAR(50)), `dept_id` (INT, foreign key), `marks` (INT)

- Sample data inserted:
  - Departments: (1, 'Computer Science'), (2, 'Mathematics'), (3, 'Physics')
  - Students: Rahul (dept 1, 85), Anita (dept 2, 92), Vijay (dept 1, 70), Priya (dept 3, 95), Arjun (dept 2, 60)

Notes:
- The script drops `Students` and `Departments` tables if they exist to allow re-running the script without errors.
- Departments are inserted before Students to avoid foreign key violations.

## Subquery examples in the script

1. Scalar subquery in SELECT
	- Query: selects each student's `name`, `marks`, and the overall average marks computed by a scalar subquery `(SELECT AVG(marks) FROM Students)`.
	- Purpose: show how a scalar subquery can be used to include a single aggregated value for every row returned by the outer query.

2. Subquery with `=`
	- Query: finds the student(s) whose `marks` equal the maximum marks across all students: `WHERE marks = (SELECT MAX(marks) FROM Students)`.
	- Purpose: find top scorer(s) using an aggregate in a subquery.

3. Subquery with `IN`
	- Query: selects students whose `dept_id` is in the result of a subquery that returns department ids for departments named 'Mathematics' or 'Physics'.
	- Purpose: filter rows based on a set produced by another query.

4. Correlated subquery
	- Query: selects students who scored above their own department's average. The subquery references the outer query's alias (`s.dept_id`) and computes `AVG(marks)` for that department.
	- Purpose: demonstrate row-by-row comparison where the subquery depends on the outer row.

5. Subquery in FROM (derived table)
	- Query: builds a derived table that selects the top scorer per department by using a subquery that computes `MAX(marks)` grouped by department (implemented via correlated subquery). The outer query joins `Departments` to that derived table to display department name with top scorer and their marks.
	- Purpose: show how subqueries can produce temporary tables that the outer query can join against.

## Practical notes and extensions

- The sample data and queries are small and meant for learning. In production scenarios, consider indexes on `dept_id` and other performance improvements for large tables.
- The derived-table pattern shown is convenient for readability but can be replaced with window functions (e.g., `ROW_NUMBER()` over partitions) where supported for more efficient top-N-per-group queries.
- You can run this script in a MySQL-compatible client (or adapt slightly for other SQL dialects) to recreate the schema and run the examples.

----

If you'd like, I can:
- add example output for each query using the current sample data,
- convert the top-scorer derived-table into a window-function version,
- or generate a script that drops and recreates only the database (without data) for testing.
