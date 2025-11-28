-- Câu 1. Tạo CSDL và các bảng
create database CompanyDB;
use CompanyDB;
create table employees (
	employee_id int auto_increment primary key,
    employee_name varchar(100) not null,
    email varchar(100) unique not null,
    salary decimal(10,2) check(salary>0),
    department varchar(50)
);
create table projects (
	project_id int auto_increment primary key,
    project_name varchar(100) not null,
    budget decimal(15,2),
    start_date date
);
create table assignments (
	assignment_id int auto_increment primary key,
    employee_id int,
    foreign key (employee_id) references employees(employee_id),
    project_id int,
    foreign key (project_id) references projects(project_id),
    hours_worked int default(0),
    assignment_date date
);


-- Câu 2: Thêm dữ liệu
insert into employees 
values 
(1,'Nguyen Van An', 'an.nguyen@company.com', 15000000, 'Ky Thuat'),
(2,'Tran Thi Binh', 'binh.tran@company.com', 12000000, 'Ke Toan'),
(3,'Le Van Cuong', 'cuong.le@company.com', 18000000, 'Ky Thuat'),
(4,'Pham Thi Dung', 'dung.pham@company.com', 10000000, 'Nhan Su'),
(5,'Hoang Van Em', 'em.hoang@company.com', 20000000, 'Quan Ly'),
(6,'Do Thi Hoa', 'hoa.do@company.com', 11000000, 'Ke Toan'),
(7,'Vu Van Giang', 'giang.vu@company.com', 14000000, 'Ky Thuat'),
(8,'Bui Thi Hang', 'hang.bui@company.com', 9000000, 'Nhan Su'),
(9,'Ngo Van Hung', 'hung.ngo@company.com', 16000000, 'Marketing'),
(10,'Trinh Thi Khoi', 'khoi.trinh@company.com', 13000000, 'Marketing');

insert into projects 
values 
(1,'Xay dung Website', 50000000, '2024-01-01'),
(2,'Phat trien App Mobile', 80000000, '2024-02-01'),
(3,'Kiem toan tai chinh', 20000000, '2024-03-01'),
(4,'Tuyen dung nhan su', 5000000, '2024-04-01'),
(5,'Chien luoc kinh doanh', 30000000, '2024-05-01'),
(6,'Bao tri he thong', 15000000, '2024-06-01'),
(7,'Bao cao thue', 10000000, '2024-07-01'),
(8,'Dao tao noi bo', 5000000, '2024-08-01'),
(9,'Quang cao Facebook', 25000000, '2024-09-01'),
(10,'Nghien cuu thi truong', 15000000, '2024-10-01');

insert into assignments 
values 
(1, 1, 1, 120, '2024-01-05'),
(2, 2, 3, 50, '2024-03-05'),
(3, 3, 2, 150, '2024-02-05'),
(4, 4, 4, 20, '2024-04-05'),
(5, 5, 5, 80, '2024-05-05'),
(6, 6, 7, 40, '2024-07-05'),
(7, 7, 6, 60, '2024-06-05'),
(8, 8, 8, 10, '2024-08-05'),
(9, 9, 9, 100, '2024-09-05'),
(10, 10, 10, 90, '2024-10-05');


-- Câu 3: Cập nhật dữ liệu
set sql_safe_updates=0;
-- 1. Cập nhật mức lương (salary) của nhân viên có tên "Nguyen Van An" thành 17000000.
update employees
set salary=17000000
where employee_name='Nguyen Van A';
-- 2. Cập nhật ngân sách (budget) của dự án "Xay dung Website" gấp đôi giá trị hiện tại.
update projects
set budget=50000000*2
where project_name like 'Xay dung Website';


-- Câu 4: Cập nhật dữ liệu
-- 1. Xóa các bản ghi phân công trong bảng Assignments nếu số giờ làm việc (hours_worked) nhỏ hơn hoặc bằng 10.
delete from assignments
where hours_worked <=10;
-- 2. Xóa dự án có tên "Dao tao noi bo" khỏi bảng Projects.
delete from projects
where project_name like 'Dao tao noi bo';


-- Câu 5: Truy vấn cơ bản (20 điểm): Hãy viết các câu lệnh để thực hiện yêu cầu sau:
-- 1. Lấy ra danh sách nhân viên thuộc phòng ban (department) là "Ke Toan".
select * from employees
where department like 'Ke Toan';
-- 2. Lấy ra danh sách các dự án có ngân sách (budget) lớn hơn 20,000,000.
select * from projects
where budget>20000000;
-- 3. Tìm kiếm các nhân viên có email chứa chữ "company.com".
select * from employees 
where email like '%company.com';
-- 4. Lấy ra danh sách nhân viên sắp xếp theo lương (salary) giảm dần.
select * from employees
order by salary desc;
-- 5. Lấy ra thông tin của 3 dự án mới nhất.
select * from projects
order by start_date desc
limit 3;


-- Câu 6: Truy vấn nhiều bảng (20 điểm): Hãy viết các câu lệnh để thực hiện yêu cầu sau:
-- 1. Lấy ra danh sách gồm: Tên nhân viên (employee_name), Phòng ban, Tên dự án (project_name) và Số giờ làm việc.
select e.employee_name, e.department, p.project_name, a.hours_worked
from assignments a
join employees e on e.employee_id=a.employee_id
join projects p on p.project_id=a.project_id;
-- 2. Lấy ra tên dự án và tên nhân viên của những dự án có ngân sách trên 30,000,000.
select p.project_name, e.employee_name 
from assignments a 
join projects p on p.project_id=a.project_id
join employees e on e.employee_id=a.employee_id
where budget>30000000;
-- 3. Hiển thị tên nhân viên và số giờ làm việc của những người đã làm việc trên 100 giờ.
select e.employee_name, a.hours_worked 
from assignments a
join employees e on e.employee_id=a.employee_id
where a.hours_worked>100;
-- 4. Hiển thị danh sách các dự án thuộc về nhân viên có chức vụ trong phòng "Ky Thuat".
select p.project_name,e.employee_id
from employees e
join assignments a on e.employee_id=a.employee_id
join projects p on a.project_id=p.project_id
where e.department like 'Ky Thuat';


-- Câu 7: Truy vấn gom nhóm (15 điểm): Hãy viết các câu lệnh để thực hiện yêu cầu sau:
-- 1. Thống kê số lượng nhân viên trong từng phòng ban (department).
select count(employee_id) as So_Luong_Nhan_Vien, department
from employees
group by department;
-- 2. Tính tổng mức lương (salary) mà công ty phải trả cho mỗi phòng ban.
select sum(salary) as Tong_Muc_luong, department
from employees 
group by department;
-- 3. Tìm những phòng ban (department) có số lượng nhân viên lớn hơn hoặc bằng 3
select count(employee_id) as SoLuongNhanVien, department
from employees 
group by department 
having count(employee_id)>=3;


-- Câu 8: Truy vấn lồng (10 điểm)
-- 1. Tìm thông tin những nhân viên (employee_name, salary) có mức lương cao nhất công ty.
select employee_name,salary
from employees
where salary=
(select max(salary) 
from employees);
-- 2. Lấy ra danh sách các dự án chưa có nhân viên nào tham gia.
