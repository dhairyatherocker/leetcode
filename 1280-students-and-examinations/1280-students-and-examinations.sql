# Write your MySQL query statement below
SELECT S.student_id  AS student_id,S.student_name AS student_name ,SUB.subject_name AS subject_name , (SELECT COUNT(*)
                                FROM Examinations AS E
                                WHERE S.student_id=E.student_id AND SUB.subject_name=E.subject_name) AS attended_exams  
FROM Students AS S JOIN Subjects AS SUB 
ORDER BY S.student_id,SUB.subject_name  

