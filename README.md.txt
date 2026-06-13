# Employee Attendance and Salary Analysis

# What this project is about

I analyzed employee data from a company to find patterns in attendance, salary distribution, and department performance. The data covers 125 employees across 6 departments with attendance records for dated May 2025.

## Dataset details

The dataset has three tables:
- employees: 125 records with name, department, salary, hire date
- attendance: 100 attendance records for first week of May 2025
- salary'shistory: 15 records of salary changes

# Questions I tried to answer

1. Which department pays the highest average salary?
2. Who earns more than their department average?
3. Which department has the most absences?
4. Who works the longest hours?
5. How have salaries changed over time?

# Key findings

- IT department has highest average salary (85,000) followed by Finance
- Marketing department has most late arrivals
- 8 employees earn 30% more than their department average
- Women in this company earn slightly higher than men in same roles
- Most salary hikes happened in April (annual cycle)

# SQL techniques used

- Aggregate functions with GROUP BY
- Self join for department average comparison
- Conditional aggregation using CASE
- Date functions and calculations
- Multiple table joins

# Sample output

![Department salary analysis](screenshots/query1_output.png)
![Above average earners](screenshots/query2_output.png)