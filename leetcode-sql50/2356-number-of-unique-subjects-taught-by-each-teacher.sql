-- LeetCode 2356. Number of Unique Subjects Taught by Each Teacher (Sorting and Grouping)
-- Solved: Wed 23 Dec 2026 · Day 30 Week 5
-- Lesson: one output row per teacher → GROUP BY teacher_id.
--         The same subject can appear in two departments, so COUNT(DISTINCT subject_id)
--         counts it once. dept_id is not needed at all.

select teacher_id, count(distinct subject_id) as cnt
from Teacher
group by teacher_id;