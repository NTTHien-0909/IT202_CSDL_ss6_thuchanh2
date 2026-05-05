create database company_db;
use company_db;

create table employees (
    emp_id int primary key,
    full_name varchar(100),
    department varchar(50)
);

insert into employees (emp_id, full_name, department)
values
(101, 'Nguyễn Văn Tuấn', 'IT'),
(102, 'Trần Mai Phương', 'IT'),
(103, 'Lê Quốc Bảo', 'Sales'),
(104, 'Phạm Hải Yến', 'Sales'),
(105, 'Hoàng Minh Trí', 'Sales'),
(106, 'Đặng Thị Hoa', 'Marketing'),
(107, 'Vũ Trọng Phụng', NULL);

select 
    department,
    COUNT(*) as TotalEmployees
from employees
group by department;

select 
    department,
    COUNT(*) as TotalEmployees
from employees
where department is not null
group by department;

select 
    department,
    COUNT(*) as TotalEmployees
from employees
where department is not null
group by department
having COUNT(*) >= 2;