-- 2. Tạo bảng student
create table student(
    student_id char(5) primary key ,
    student_name varchar(100) not null,
    student_dob date
);
-- 3. Tạo bảng course
create table course(
    course_id serial primary key ,
    course_name varchar(150) not null unique,
    course_credits int not null
);
-- 4. Tạo bảng enrollments
/*
    - GP1: Mỗi sinh viên chỉ đăng ký môn học 1 lần
    - GP2: Mỗi sinh viên có thể đăng ký môn học nhiều lần
*/
create type  enum_gade as enum('A','B','C','D','F');
create table enrollments(
    -- 1 sinh viên đăng ký môn học nhiều lần
    enrollment_id serial primary key ,
    student_id char(5),
    foreign key (student_id) references student(student_id),
    course_id int,
    foreign key (course_id) references course(course_id),
    -- 1 sinh viên chỉ đăng ký môn học 1 lần duy nhất
    --primary key (student_id,course_id)
    -- enrollment_gade char(1) check(enrollment_gade in ('A','B','C','D','F'))
    enrollment_gade enum_gade
);

-- 5. Thêm 1 sinh viên đầy đủ dữ liệu
insert into student
values('SV001','Nguyễn Văn A','2000-03-31');
-- 6. Thêm 2 sinh viên đầy đủ dữ liệu
insert into student
values('SV002','Nguyễn Văn B','2000-04-23'),
        ('SV003','Nguyễn Văn C','2000-05-05');
-- 7. Thêm 1 sinh viên gồm mã sinh viên và tên sinh viên
insert into student(student_id,student_name)
values('SV004','Nguyễn Văn D');
select * from student;
-- 8. Thêm mới 1 khóa học đầy đủ thông tin
insert into course(course_name, course_credits)
values('Lập trình Java',3);
insert into course
values(5,'Postgres',3);
select * from course;
-- 9. Cập nhật sinh viên có mã là 'SV002' thành tên 'Nguyễn Văn Bình'
update student
set student_name = 'Nguyễn Văn Bình'
where student_id = 'SV002';
-- 10. Cập nhật sinh viên có tên mã là 'SV001' thành tên 'Ngô Bảo Châu', ngày sinh 01-01-2005
update student
set student_name = 'Ngô Bảo Châu',
    student_dob = '2005-01-01'
where student_id = 'SV001';
-- Lưu ý: khi không sử dụng điều kiện where thì sẽ cập nhật tất cả thông tin của bảng
-- Cập nhật tất cả ngày sinh của sinh viên thành 01-01-2005
update student
set student_dob = '2005-01-01';
-- 11. Xóa dữ liệu sinh viên có mã là 'SV004'
delete from student where student_id = 'SV004';
-- 12. Xóa sinh viên có mã là 'SV001'
insert into enrollments(student_id, course_id, enrollment_gade)
values ('SV001',1,'A');
select * from enrollments;
delete from student where student_id = 'SV001'; -- Không xóa được vì SV001 đang được tham chiếu đến từ Enrollment
-- 13. Lấy thông tin ngày giờ hiện của server cài CSDL
select current_date;
/*
    TRONG MỆNH ĐỀ SELECT CÓ CÁC TỪ KHÓA:
    * : Lấy tất cả dữ liệu
    column1, column2....: Lấy thông tin các cột column1, column2...
    distinct: lấy dữ liệu không trùng lặp
    function: các hàm của postgres
    operator: các toán tử (+ , - , *, /)
*/
-- 14. Lấy tất cả thông tin các sinh viên trong bảng student
select * from student;
-- 15. Lấy thong tin sinh viên gồm mã sinh viên và tên sinh viên
select s.student_id, s.student_name
from student as s;
-- 16. Lấy ra tất cả các sinh viên đã đăng ký môn học
insert into enrollments(student_id, course_id, enrollment_gade)
values ('SV002',1,'A'),
       ('SV001',5,'B');
select distinct e.student_id
from enrollments e;
-- 17. Lấy thông tin tín chỉ của môn học (mặc định mỗi môn được cộng thêm 1 tín)
select (c.course_credits + 1) as Tinchi
from course c;
/*
    LIMIT: lấy bao nhiêu dữ liệu
    OFFSET: Lấy từ vị trí nào
*/
-- 18. Lấy thông tin 2 sinh viên đầu tiên
select *
from student
limit 2;
-- 19. Lấy thông tin 2 sinh viên từ vị trí 1
select *
from student
limit 2 offset 1;
/*
    WHERE: Điều kiện lấy dữ liệu
    Toán tử so sanh: >, <, >=, <=, =, != hoặc <>
    Toán tử logic: AND, OR, NOT
    Between a and b: trong khoảng a,b lấy cả đầu mút
    in (a,b,c): a or b or c: thỏa mãn 1 trong các giá trị
    like: So sánh chuỗi - So sánh tương đối
        - %: đại diện cho 0, 1 hoặc nhiều ký tự bất kỳ
        - _ : đại diện cho 1 ký tự bất kỳ
*/
-- 20. Lấy các sinh viên được sinh trước ngày 01-01-2025
select *
from student s
where s.student_dob <= '2005-01-01';
-- 21. Lấy các sinh viên được sinh trước ngày 01-01-2025 và có tên là 'Nguyễn Văn C'
select *
from student s
where s.student_dob <= '2005-01-01' and s.student_name = 'Nguyễn Văn C';
-- 22. Lấy các sinh viên có ngày sinh nằm trong khoảng từ 10-12-2004 đến 31-03-2005
-- C1:
select *
from student s
where s.student_dob >= '2004-12-10' and s.student_dob <= '2005-03-31';
-- C2: between
select *
from student s
where s.student_dob between '2004-12-10' and '2005-03-31';
-- 23. Lấy các sinh viên có ngày sinh là '2004-12-10' hoặc '2005-01-01' hoặc '2005-03-31'
-- C1:
select *
from student s
where s.student_dob = '2004-12-10' or s.student_dob = '2005-01-01' or s.student_dob = '2005-03-31';
-- C2: dùng in
select *
from student s
where s.student_dob in ('2004-12-10','2005-01-01','2005-03-31');
-- 24. Lấy tất cả sinh viên có tên bắt đầu là Nguyễn
select *
from student s
where s.student_name like 'Nguyễn%';
-- 25. Lấy tất cả các sinh viên có ký tự thứ 2 là g
select *
from student s
where s.student_name like '_g%';
-- 26. Lấy sinh viên có ngày sinh là null
select *
from student s
where s.student_dob is null;
-- 27. Lấy các sinh viên có ngày sinh khác null
select *
from student s
where s.student_dob is not null;
/*
    ORDER BY: Sắp xếp tăng dần hoặc giảm dần
    ASC (mặc định): Tăng dần
    DESC: Giảm dần
*/
-- 28. Sắp xếp sinh viên theo ngày sinh tăng dần
select *
from student s
order by s.student_dob ASC;
-- 29. Sắp xếp sinh viên theo ngày sinh tăng dần,
-- những sinh viên cùng ngày sinh thì sắp xếp theo tên giảm dần
select *
from student s
order by s.student_dob, s.student_name DESC;