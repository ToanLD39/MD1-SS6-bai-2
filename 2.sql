CREATE TABLE Employee (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    department VARCHAR(50),
    salary NUMERIC(10,2),
    hire_date DATE
);

INSERT INTO Employee (full_name, department, salary, hire_date)
VALUES
('Nguyễn Văn An', 'IT', 8000000, '2023-02-15'),
('Trần Thị Bình', 'HR', 5500000, '2022-10-10'),
('Lê Hoàng Nam', 'IT', 9500000, '2023-05-20'),
('Phạm Quang Anh', 'Finance', 7200000, '2024-01-05'),
('Vũ Minh Anh', 'Sales', 4800000, '2023-03-12'),
('Đặng Thị Lan', 'IT', 6000000, '2023-07-01');

UPDATE Employee
SET salary = salary * 1.10
WHERE LOWER(department) = 'it';

DELETE FROM Employee
WHERE salary < 6000000;

SELECT *
FROM Employee
WHERE LOWER(full_name) LIKE '%an%';

SELECT *
FROM Employee
WHERE hire_date BETWEEN '2023-01-01' AND '2023-12-31';
