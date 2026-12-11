SELECT employee_id, first_name, last_name, job_title, salary FROM employees ORDER BY salary DESC;

SELECT e.first_name || ' ' || e.last_name AS employee, m.first_name || ' ' || m.last_name AS reports_to
FROM employees e
LEFT JOIN employees m ON m.employee_id = e.manager_id;

SELECT c.company_name, c.monthly_fee, e.first_name AS account_manager
FROM clients c
JOIN employees e ON e.employee_id = c.account_manager_id
ORDER BY c.company_name;

SELECT ca.name AS campaign, e.first_name, e.job_title, ct.hours_planned
FROM campaign_team ct
JOIN campaigns ca ON ca.campaign_id = ct.campaign_id
JOIN employees e ON e.employee_id = ct.employee_id
ORDER BY ca.name, e.first_name;

SELECT e.first_name, COUNT(*) AS published_posts
FROM posts p
JOIN employees e ON e.employee_id = p.author_id
WHERE p.status = 'Published'
GROUP BY e.first_name
ORDER BY published_posts DESC;

SELECT c.company_name, SUM(p.likes + p.comments + p.shares) AS engagement
FROM clients c
JOIN campaigns ca ON ca.client_id = c.client_id
JOIN posts p ON p.campaign_id = ca.campaign_id
GROUP BY c.company_name
ORDER BY engagement DESC;

SELECT c.company_name, i.amount, i.due_date, i.status
FROM invoices i
JOIN clients c ON c.client_id = i.client_id
WHERE i.status <> 'Paid'
ORDER BY i.due_date;
