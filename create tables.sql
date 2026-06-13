CREATE TABLE employees (
    employee_id INT,
    employee_name VARCHAR(60),
    gender VARCHAR(10),
    department VARCHAR(40),
    job_title VARCHAR(50),
    salary DECIMAL(10,2),
    hire_date DATE,
    manager_id INT,
    email VARCHAR(80),
    phone VARCHAR(20)
);

CREATE TABLE attendance (
    attendance_id INT,
    employee_id INT,
    attendance_date DATE,
    check_in_time TIME,
    check_out_time TIME,
    status VARCHAR(20),
    overtime_hours DECIMAL(5,2),
    remarks VARCHAR(100)
);

CREATE TABLE salary_history (
    salary_id INT,
    employee_id INT,
    effective_date DATE,
    old_salary DECIMAL(10,2),
    new_salary DECIMAL(10,2),
    reason VARCHAR(100)
);