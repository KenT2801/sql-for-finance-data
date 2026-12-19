-- LeetCode 550. Game Play Analysis IV (Basic Aggregate Functions)
-- Solved: Sat 19 Dec 2026 · Day 26 Week 4
-- Lesson: CTE = each player's first login with MIN(event_date) + GROUP BY player_id.
--         GROUP BY rule: select only group columns + aggregates (SELECT * gives ambiguous columns).
--         LEFT JOIN back to Activity ON same player AND event_date = first day + 1
--         → returning players get a row, others get NULL.
--         Date maths: DATE_ADD(date, INTERVAL 1 DAY), never date + 1 (turns into a number, breaks at month end).
--         COUNT(col) skips NULLs (returning players), COUNT(*) counts rows (all players).
--         INNER JOIN instead would drop non-returners → fraction always 1.00.

with first_date as
(
    select player_id,
    min(event_date) as first_date_value
    from Activity
    group by player_id
)
select
round(count(Activity.event_date) / count(*), 2) as fraction
from first_date
left join Activity
on first_date.player_id = Activity.player_id
and Activity.event_date = date_add(first_date_value, interval 1 day);