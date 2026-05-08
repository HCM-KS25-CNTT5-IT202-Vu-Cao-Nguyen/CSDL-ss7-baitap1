-- Sai:
SELECT title, price
FROM Courses
WHERE price = (
    SELECT price
    FROM Courses
    WHERE instructor_id = 5
);

-- Lý do lỗi:
-- Toán tử = chỉ so sánh với 1 giá trị duy nhất.
-- Nhưng instructor_id = 5 hiện có nhiều khóa học -> subquery trả về nhiều dòng.
-- => SQL báo lỗi: Subquery returns more than 1 row



-- Đúng:
SELECT title, price
FROM Courses
WHERE price IN (
    SELECT price
    FROM Courses
    WHERE instructor_id = 5
);