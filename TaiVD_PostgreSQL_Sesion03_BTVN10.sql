CREATE DATABASE CompanyDB;

CREATE TABLE departments
(
    dep_id   SERIAL PRIMARY KEY,
    dep_name VARCHAR(100)
);

CREATE TABLE employees
(
    emp_id SERIAL PRIMARY KEY,
    name   VARCHAR(100) NOT NULL,
    dob    DATE,
    dep_id INT,
    CONSTRAINT departments_employees FOREIGN KEY (dep_id) REFERENCES departments (dep_id)
);

CREATE TABLE projects
(
    project_id   SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    start_date   DATE,
    end_date     DATE
);

CREATE TABLE employee_projects
(
    emp_id INT,
    pro_id INT,
    PRIMARY KEY (emp_id, pro_id),
    CONSTRAINT employees_employee_projects FOREIGN KEY (emp_id) REFERENCES employees (emp_id),
    CONSTRAINT projects_employee_projects FOREIGN KEY (pro_id) REFERENCES projects (project_id)
);