-- LeetCode 620. Not Boring Movies (Basic Aggregate Functions)
-- Solved: Tue 15 Dec 2026 · Day 22 Week 4
-- Lesson: % = modulo (remainder), so id % 2 = 1 keeps odd ids (MOD(id, 2) works too).
--         != and <> both mean "not equal" (<> is the SQL standard).
--         Comparing with != also drops NULL descriptions (NULL comparisons are unknown).

select id, movie, description, rating
from Cinema
where id % 2 = 1 and description != 'boring'
order by rating desc;
