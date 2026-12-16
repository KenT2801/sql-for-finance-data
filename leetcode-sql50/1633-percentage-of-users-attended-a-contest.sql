-- LeetCode 1633. Percentage of Users Attended a Contest (Basic Aggregate Functions)
-- Solved: Wed 16 Dec 2026 · Day 23 Week 4
-- Lesson: after GROUP BY, COUNT only sees the rows in its own pile (one contest),
--         so a JOIN + count(u.user_id) gave 1/1 = 100% for every contest.
--         The denominator (ALL users) lives outside the piles → scalar subquery
--         (SELECT COUNT(user_id) FROM Users) = one number on every row.
--         No JOIN needed: unregistered users only matter in the denominator,
--         and a LEFT JOIN from Users would create a fake NULL contest pile.
--         Debug habit: run SELECT * with the joins and NO GROUP BY to see the real table first.

select
    contest_id,
    round(count(r.user_id)
          / (select count(user_id) from Users)
          * 100, 2) as percentage
from Register r
group by contest_id
order by percentage desc, contest_id asc;