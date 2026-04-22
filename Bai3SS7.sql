-- Phân tích: 
-- Đối với 2 câu lệnh thì câu lệnh where not in thì nó sẽ so sánh với từng giá trị trong not in, nếu đúng thì nó mới trả về dữ liệu đó 
-- Còn đối với WHERE NOT EXISTS thì nó sẽ lọc ra những bản ghi mà không tồn tại trong đó khi đó nó sẽ tốt hơn not in khi không phải so sánh với từng giá trị trong đó 

-- Viết code: 
select * 
from students 
where not exists(
select student_id
from payments
where students.student_id = payments.student_id
);