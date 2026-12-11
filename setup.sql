CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    job_title VARCHAR(50) NOT NULL,
    salary NUMERIC(10,2) NOT NULL CHECK (salary > 0),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE clients (
    client_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL UNIQUE,
    industry VARCHAR(50) NOT NULL,
    contact_email VARCHAR(100) NOT NULL UNIQUE,
    monthly_fee NUMERIC(10,2) NOT NULL CHECK (monthly_fee >= 0),
    status VARCHAR(20) NOT NULL DEFAULT 'Active' CHECK (status IN ('Active', 'Paused', 'Churned')),
    signed_on DATE NOT NULL DEFAULT CURRENT_DATE,
    account_manager_id INTEGER NOT NULL REFERENCES employees(employee_id)
);

CREATE TABLE campaigns (
    campaign_id SERIAL PRIMARY KEY,
    client_id INTEGER NOT NULL REFERENCES clients(client_id),
    name VARCHAR(100) NOT NULL,
    goal VARCHAR(20) NOT NULL CHECK (goal IN ('Awareness', 'Engagement', 'Leads', 'Sales')),
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    budget NUMERIC(10,2) NOT NULL CHECK (budget >= 0),
    CHECK (end_date >= start_date)
);

CREATE TABLE campaign_team (
    campaign_id INTEGER NOT NULL REFERENCES campaigns(campaign_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    hours_planned INTEGER NOT NULL DEFAULT 0 CHECK (hours_planned >= 0),
    PRIMARY KEY (campaign_id, employee_id)
);

CREATE TABLE posts (
    post_id SERIAL PRIMARY KEY,
    campaign_id INTEGER NOT NULL REFERENCES campaigns(campaign_id),
    author_id INTEGER NOT NULL REFERENCES employees(employee_id),
    platform VARCHAR(20) NOT NULL CHECK (platform IN ('Instagram', 'Facebook', 'TikTok', 'LinkedIn', 'YouTube')),
    post_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Draft' CHECK (status IN ('Draft', 'Scheduled', 'Published')),
    likes INTEGER NOT NULL DEFAULT 0 CHECK (likes >= 0),
    comments INTEGER NOT NULL DEFAULT 0 CHECK (comments >= 0),
    shares INTEGER NOT NULL DEFAULT 0 CHECK (shares >= 0)
);

CREATE TABLE invoices (
    invoice_id SERIAL PRIMARY KEY,
    client_id INTEGER NOT NULL REFERENCES clients(client_id),
    amount NUMERIC(10,2) NOT NULL CHECK (amount > 0),
    issue_date DATE NOT NULL,
    due_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Sent' CHECK (status IN ('Sent', 'Paid', 'Overdue')),
    paid_date DATE,
    CHECK (due_date >= issue_date)
);

INSERT INTO employees (first_name, last_name, email, job_title, salary, hire_date, manager_id) VALUES
    ('Anna', 'Hovhannisyan', 'anna@agency.example', 'Agency Director', 3200, '2024-03-01', NULL),
    ('David', 'Petrosyan', 'david@agency.example', 'Account Manager', 1800, '2024-05-15', 1),
    ('Mariam', 'Sargsyan', 'mariam@agency.example', 'Copywriter', 1300, '2024-06-01', 2),
    ('Tigran', 'Avetisyan', 'tigran@agency.example', 'Graphic Designer', 1400, '2025-01-10', 2),
    ('Lilit', 'Grigoryan', 'lilit@agency.example', 'Video Editor', 1500, '2025-02-03', 2),
    ('Karen', 'Mkrtchyan', 'karen@agency.example', 'Paid Media Specialist', 1700, '2025-04-20', 1);

INSERT INTO clients (company_name, industry, contact_email, monthly_fee, status, signed_on, account_manager_id) VALUES
    ('Brewhouse Coffee', 'Food', 'info@brewhouse.example', 900, 'Active', '2025-08-01', 2),
    ('Nomad Fitness', 'Fitness', 'info@nomadfit.example', 650, 'Active', '2025-10-01', 2),
    ('Lumen Dental', 'Healthcare', 'info@lumen.example', 1200, 'Active', '2025-09-15', 1),
    ('Kiteline Travel', 'Travel', 'info@kiteline.example', 1500, 'Paused', '2025-06-01', 1),
    ('Pixel Bakery', 'Food', 'info@pixelbakery.example', 550, 'Active', '2025-12-01', 2);

INSERT INTO campaigns (client_id, name, goal, start_date, end_date, budget) VALUES
    (1, 'Autumn Latte', 'Awareness', '2026-09-01', '2026-10-15', 1200),
    (1, 'Holiday Gift Cards', 'Sales', '2026-11-15', '2026-12-31', 1500),
    (2, 'New Year Challenge', 'Engagement', '2026-12-01', '2027-01-31', 900),
    (3, 'Free Whitening Consult', 'Leads', '2026-10-01', '2026-11-30', 1400),
    (4, 'Summer Destinations', 'Awareness', '2026-05-01', '2026-08-31', 2200),
    (5, 'Christmas Cookies', 'Sales', '2026-11-20', '2026-12-24', 800);

INSERT INTO campaign_team (campaign_id, employee_id, hours_planned) VALUES
    (1, 2, 10), (1, 3, 20), (1, 5, 25),
    (2, 2, 8), (2, 3, 15), (2, 4, 18), (2, 6, 20),
    (3, 2, 6), (3, 3, 12), (3, 5, 30),
    (4, 1, 8), (4, 3, 16), (4, 4, 14),
    (5, 1, 10), (5, 6, 40),
    (6, 2, 6), (6, 4, 12), (6, 5, 20);

INSERT INTO posts (campaign_id, author_id, platform, post_date, status, likes, comments, shares) VALUES
    (1, 3, 'Instagram', '2026-09-02', 'Published', 310, 24, 18),
    (1, 5, 'TikTok', '2026-09-08', 'Published', 1420, 96, 212),
    (1, 3, 'Instagram', '2026-09-15', 'Published', 280, 19, 33),
    (2, 3, 'Instagram', '2026-11-18', 'Published', 190, 12, 15),
    (2, 4, 'Instagram', '2026-12-03', 'Published', 110, 6, 9),
    (2, 3, 'Instagram', '2026-12-10', 'Published', 240, 15, 28),
    (2, 5, 'TikTok', '2026-12-16', 'Scheduled', 0, 0, 0),
    (3, 3, 'Instagram', '2026-12-01', 'Published', 390, 33, 64),
    (3, 5, 'YouTube', '2026-12-02', 'Published', 1100, 84, 230),
    (3, 3, 'Instagram', '2026-12-15', 'Draft', 0, 0, 0),
    (4, 3, 'Facebook', '2026-10-05', 'Published', 210, 14, 20),
    (4, 4, 'Instagram', '2026-10-12', 'Published', 690, 47, 98),
    (4, 3, 'Facebook', '2026-11-20', 'Published', 130, 9, 11),
    (5, 3, 'Instagram', '2026-05-10', 'Published', 2100, 150, 400),
    (5, 3, 'LinkedIn', '2026-06-15', 'Published', 75, 18, 22),
    (6, 3, 'Instagram', '2026-11-22', 'Published', 1260, 93, 240),
    (6, 5, 'TikTok', '2026-11-28', 'Published', 3150, 210, 560),
    (6, 4, 'Instagram', '2026-12-06', 'Published', 980, 61, 170),
    (6, 5, 'TikTok', '2026-12-13', 'Scheduled', 0, 0, 0);

INSERT INTO invoices (client_id, amount, issue_date, due_date, status, paid_date) VALUES
    (1, 900, '2026-10-01', '2026-10-15', 'Paid', '2026-10-12'),
    (1, 900, '2026-11-01', '2026-11-15', 'Paid', '2026-11-13'),
    (1, 900, '2026-12-01', '2026-12-15', 'Sent', NULL),
    (2, 650, '2026-11-01', '2026-11-15', 'Overdue', NULL),
    (2, 650, '2026-12-01', '2026-12-15', 'Sent', NULL),
    (3, 1200, '2026-10-01', '2026-10-15', 'Paid', '2026-10-08'),
    (3, 1200, '2026-11-01', '2026-11-15', 'Paid', '2026-11-10'),
    (3, 1200, '2026-12-01', '2026-12-15', 'Sent', NULL),
    (4, 1500, '2026-10-01', '2026-10-15', 'Paid', '2026-10-14'),
    (5, 550, '2026-11-01', '2026-11-15', 'Paid', '2026-11-15'),
    (5, 550, '2026-12-01', '2026-12-15', 'Sent', NULL);
