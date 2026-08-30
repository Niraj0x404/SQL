USE sql_hr;
SELECT e.employee_id,
e.first_name,
ei.first_name  AS manager
FROM sql_hr.employees AS e
JOIN sql_hr.employees AS ei
ON e.reports_to=ei.employee_id;