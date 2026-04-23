
-- code cũ
SELECT title, price
FROM Courses
WHERE price = (SELECT price FROM Courses WHERE instructor_id = 5);

-- phân tích 
-- Do toán tử "=" chỉ nhận đúng 1 giá trị.
-- Subquery trả về nhiều giá, khiến MySQL báo lỗi "Subquery returns more than 1 row".
-- Khi giảng viên có nhiều khóa học, subquery trả về nhiều giá , dấn đến phép so sánh trở nên vô nghĩa.

-- sửalterSELECT title, price
SELECT title, price
FROM Courses
WHERE price IN (
    SELECT price 
    FROM Courses 
    WHERE instructor_id = 5
);

