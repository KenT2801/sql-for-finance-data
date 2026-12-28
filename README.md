# SQL for Finance Data

Learning SQL from the ground up for finance data roles (credit risk, fraud, customer analytics).
Part of my 66-day sprint (24 Nov 2026 → 28 Jan 2027).

## Progress
_Last updated: 28 Dec 2026_

| Track | Status |
|---|---|
| MySQL 8.0 + Workbench setup | ✅ |
| Alex: basics (SELECT, WHERE, GROUP BY, HAVING, ORDER BY) | ✅ |
| Alex: joins, unions, string functions, CASE, subqueries, window functions | ✅ |
| Alex: CTEs and temp tables | ✅ |
| Alex: Data Cleaning project | ⏳ duplicates and standardising done, now on nulls and blanks |
| Alex: EDA project | ⬜ |
| LeetCode SQL 50 | 24 / 50 |

LeetCode sections finished: Select, Basic Joins, Basic Aggregate Functions. In progress: Sorting and Grouping.

## What's in here
| Folder | Contents |
|---|---|
| `alex-series/` | My version of each lesson's queries, plus my own practice tests |
| `leetcode-sql50/` | My solutions, named by problem number (from the joins section onwards) |
| `finance-twists/` | Concepts applied to finance-style data |

## What I've learned
- **Query order:** WHERE runs before SELECT, so it can't use an alias created in SELECT.
- **WHERE vs HAVING:** WHERE filters rows before grouping, HAVING filters groups after.
- **LEFT JOIN + IS NULL:** finds rows with no match, such as customers with no loans.
- **Aggregates and NULL:** aggregates skip NULLs, except `COUNT(*)`.
- **Window functions:** put a group calculation next to every row without losing rows. To filter on the result, wrap it in a CTE.
- **Check row counts after every load:** my staging table had 4,722 rows instead of 2,361 because the insert ran twice.

## Rules I follow
- Every query is typed by me. No AI-written SQL.
- If I look at a solution, I redo it from a blank editor before it counts.

## Sources
- [Alex The Analyst: MySQL YouTube Series](https://github.com/AlexTheAnalyst/MySQL-YouTube-Series)
- [LeetCode SQL 50](https://leetcode.com/studyplan/top-sql-50/)

## Setup
MySQL Community Server 8.0 + MySQL Workbench (local, Windows).

Follow the weekly log at [kentrinh.net](https://kentrinh.net).