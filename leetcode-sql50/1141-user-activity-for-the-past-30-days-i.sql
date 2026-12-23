-- LeetCode 1141. User Activity for the Past 30 Days I (Sorting and Grouping)
-- Solved: Wed 23 Dec 2026 · Day 30 Week 5
-- Lesson: one output row per day → GROUP BY activity_date, COUNT(DISTINCT user_id).
--         BUG I hit: INTERVAL 30 DAY with BETWEEN gives 31 days, because both ends count.
--         Rule: a window of N days including the end date → subtract N - 1.
--         Check: test it with a tiny 3-day window and count the days.

select activity_date as day, count(distinct user_id) as active_users
from Activity
where activity_date
    between date_sub('2019-07-27', interval 29 day) and '2019-07-27'
group by activity_date;