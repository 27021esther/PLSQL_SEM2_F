* QUESTION 2.1 */
SELECT
    e.first_name || ' ' || e.last_name AS employee_name, -- Employee name
    j.job_title,                                         -- Current job title
    d.department_name,                                   -- Current department
    COUNT(jh.job_id) AS job_changes                      -- Number of past job changes
FROM hr.employees e
JOIN hr.job_history jh
    ON e.employee_id = jh.employee_id                    -- Link to job history
JOIN hr.jobs j
    ON e.job_id = j.job_id
JOIN hr.departments d
    ON e.department_id = d.department_id
GROUP BY
    e.employee_id,
    e.first_name,
    e.last_name,
    j.job_title,
    d.department_name
HAVING COUNT(jh.job_id) >= 2;                             -- At least two job changes


/* QUESTION 2.2 */
SELECT
    d.department_name,                                   -- Department name
    MIN(e.salary) AS min_salary                          -- Minimum salary in department
FROM hr.departments d
JOIN hr.employees e
    ON d.department_id = e.department_id
GROUP BY d.department_name
HAVING MIN(e.salary) >
       (
           SELECT MIN(e2.salary)                         -- Minimum salary in IT department
           FROM hr.employees e2
           JOIN hr.departments d2
               ON e2.department_id = d2.department_id
           WHERE d2.department_name = 'IT'
       );


/* QUESTION 2.3 */
SELECT
    e.employee_id,                                       -- Employee ID
    e.first_name || ' ' || e.last_name AS employee_name, -- Employee name
    j.job_title,                                         -- Job title
    e.salary                                             -- Salary
FROM hr.employees e
JOIN hr.jobs j
    ON e.job_id = j.job_id
WHERE e.employee_id NOT IN                               -- Exclude managers
      (
          SELECT DISTINCT manager_id
          FROM hr.employees
          WHERE manager_id IS NOT NULL
      )
ORDER BY e.salary DESC;                                  -- Highest salary first
