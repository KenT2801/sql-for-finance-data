-- 1280 Students and Examinations (LeetCode SQL 50, Basic Joins), 8 Dec 2026
-- Lesson: grid → LEFT JOIN events → COUNT. CROSS JOIN (Cartesian product) builds every
--         student x subject pair; LEFT JOIN keeps pairs with no exam. Match on BOTH columns.
--         COUNT(*) counts rows (empty cell = 1); COUNT(e.col) counts real data (empty cell = 0).
select s.student_id, s.student_name, sub.subject_name, count(e.subject_name) as attended_exams
from students s cross join subjects sub left join examinations e
on s.student_id = e.student_id and sub.subject_name = e.subject_name
group by s.student_id, sub.subject_name
order by s.student_id, sub.subject_name;