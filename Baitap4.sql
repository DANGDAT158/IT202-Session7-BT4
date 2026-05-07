/*
1. Khám nghiệm tử thi
Trong SQL:
NOT IN (1, 2, NULL)
được hiểu tương đương:
id <> 1
AND id <> 2
AND id <> NULL
Vấn đề nằm ở:
id <> NULL
Trong Boolean Logic của SQL:
mọi phép so sánh với NULL
đều trả về:
UNKNOWN
không phải TRUE hay FALSE.
Khi đó biểu thức trở thành:
TRUE AND TRUE AND UNKNOWN
Kết quả cuối cùng:
UNKNOWN
Mà trong mệnh đề WHERE, chỉ những dòng có kết quả:
TRUE
mới được lấy.
Do đó toàn bộ query trả về:
0 dòng dữ liệu
*/

/*
2. Giải pháp kiến trúc
Cần loại bỏ dữ liệu NULL ngay trong Subquery:
WHERE course_id IS NOT NULL
Điều này giúp tập dữ liệu trong NOT IN luôn sạch và tránh lỗi logic do NULL.
*/

SELECT *
FROM Courses
WHERE id NOT IN (
    SELECT course_id
    FROM Enrollments
    WHERE course_id IS NOT NULL
);