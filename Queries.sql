SELECT e.department, 
       COUNT(e.employee_id) as total_employees,
       ROUND(AVG(e.salary), 0) as average_salary,
       MIN(e.salary) as min_salary,
       MAX(e.salary) as max_salary
FROM employees e
GROUP BY e.department
ORDER BY average_salary DESC;

SELECT e.employee_name, 
       e.department,
       e.salary,
       ROUND(AVG(e2.salary), 0) as dept_average
FROM employees e
JOIN employees e2 ON e.department = e2.department
GROUP BY e.employee_id, e.employee_name, e.department, e.salary
HAVING e.salary > AVG(e2.salary)
ORDER BY e.department, e.salary DESC;

SELECT e.department,
       COUNT(CASE WHEN a.status = 'Absent' THEN 1 END) as total_absences,
       COUNT(CASE WHEN a.status = 'Late Arrival' THEN 1 END) as late_arrivals,
       COUNT(CASE WHEN a.status = 'Leave' THEN 1 END) as planned_leaves,
       COUNT(a.attendance_id) as total_days
FROM employees e
JOIN attendance a ON e.employee_id = a.employee_id
GROUP BY e.department;

SELECT e.employee_name,
       e.department,
       COUNT(a.attendance_id) as days_present,
       ROUND(AVG(
           CASE 
               WHEN a.check_in_time IS NOT NULL AND a.check_out_time IS NOT NULL 
               THEN TIMESTAMPDIFF(HOUR, a.check_in_time, a.check_out_time)
               ELSE 0
           END
       ), 1) as avg_hours_per_day
FROM employees e
JOIN attendance a ON e.employee_id = a.employee_id
WHERE a.status = 'Present'
GROUP BY e.employee_id, e.employee_name, e.department
HAVING days_present > 2
ORDER BY avg_hours_per_day DESC;

SELECT e.employee_name,
       e.department,
       e.job_title,
       e.salary,
       DATEDIFF(CURDATE(), e.hire_date) as days_with_company,
       ROUND(DATEDIFF(CURDATE(), e.hire_date) / 365, 1) as years_completed
FROM employees e
WHERE e.salary > 60000
ORDER BY years_completed DESC;

SELECT e.employee_name,
       e.department,
       sh.old_salary,
       sh.new_salary,
       (sh.new_salary - sh.old_salary) as salary_hike,
       ROUND(((sh.new_salary - sh.old_salary) / sh.old_salary) * 100, 2) as hike_percentage,
       sh.reason,
       sh.effective_date
FROM salary_history sh
JOIN employees e ON sh.employee_id = e.employee_id
ORDER BY hike_percentage DESC;

SELECT DATE(a.attendance_date) as date,
       COUNT(CASE WHEN a.status = 'Present' THEN 1 END) as present_count,
       COUNT(CASE WHEN a.status = 'Absent' THEN 1 END) as absent_count,
       COUNT(CASE WHEN a.status = 'Late Arrival' THEN 1 END) as late_count,
       COUNT(CASE WHEN a.status = 'Leave' THEN 1 END) as leave_count,
       COUNT(a.attendance_id) as total_employees
FROM attendance a
GROUP BY DATE(a.attendance_date)
ORDER BY date;

SELECT e.gender,
       COUNT(e.employee_id) as total_employees,
       ROUND(AVG(e.salary), 0) as avg_salary,
       MAX(e.salary) as highest_salary,
       MIN(e.salary) as lowest_salary
FROM employees e
GROUP BY e.gender;

SELECT e.department,
       e.job_title,
       COUNT(e.employee_id) as employee_count,
       ROUND(AVG(e.salary), 0) as avg_salary_for_role
FROM employees e
GROUP BY e.department, e.job_title
ORDER BY e.department, avg_salary_for_role DESC;