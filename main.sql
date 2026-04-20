SELECT E.id, E.name, D.value, D.attribute 
FROM employees E 
JOIN ( 
  SELECT id, attribute, value 
  FROM ( 
    SELECT id, salary, bonus, overtime 
    FROM employee_data 
  ) AS SourceTable 
  UNPIVOT ( 
    value 
    FOR attribute IN (salary, bonus, overtime) 
  ) AS UnpivotTable 
) D 
ON E.id = D.id 
ORDER BY E.id, D.attribute 

CREATE TABLE employees ( 
  id INT, 
  name VARCHAR(255) 
) 

CREATE TABLE employee_data ( 
  id INT, 
  salary DECIMAL(10, 2), 
  bonus DECIMAL(10, 2), 
  overtime DECIMAL(10, 2) 
) 

INSERT INTO employees (id, name) 
VALUES (1, 'John'), (2, 'Alice'), (3, 'Bob') 

INSERT INTO employee_data (id, salary, bonus, overtime) 
VALUES (1, 50000.00, 10000.00, 2000.00), 
       (2, 60000.00, 15000.00, 3000.00), 
       (3, 70000.00, 20000.00, 4000.00) 

SELECT * FROM employees 

SELECT * FROM employee_data 

SELECT E.id, E.name, D.value, D.attribute 
FROM employees E 
JOIN ( 
  SELECT id, attribute, value 
  FROM ( 
    SELECT id, salary, bonus, overtime 
    FROM employee_data 
  ) AS SourceTable 
  UNPIVOT ( 
    value 
    FOR attribute IN (salary, bonus, overtime) 
  ) AS UnpivotTable 
) D 
ON E.id = D.id 
ORDER BY E.id, D.attribute 

DROP TABLE employees 

DROP TABLE employee_data 

CREATE TABLE customers ( 
  id INT, 
  name VARCHAR(255), 
  address VARCHAR(255) 
) 

CREATE TABLE order_data ( 
  id INT, 
  customer_id INT, 
  order_date DATE, 
  total DECIMAL(10, 2) 
) 

INSERT INTO customers (id, name, address) 
VALUES (1, 'John', 'New York'), (2, 'Alice', 'London'), (3, 'Bob', 'Paris') 

INSERT INTO order_data (id, customer_id, order_date, total) 
VALUES (1, 1, '2022-01-01', 1000.00), 
       (2, 1, '2022-01-15', 2000.00), 
       (3, 2, '2022-02-01', 1500.00), 
       (4, 3, '2022-03-01', 2500.00) 

SELECT C.id, C.name, D.value, D.attribute 
FROM customers C 
JOIN ( 
  SELECT customer_id, attribute, value 
  FROM ( 
    SELECT customer_id, order_date, total 
    FROM order_data 
  ) AS SourceTable 
  UNPIVOT ( 
    value 
    FOR attribute IN (order_date, total) 
  ) AS UnpivotTable 
) D 
ON C.id = D.customer_id 
ORDER BY C.id, D.attribute 

SELECT * FROM customers 

SELECT * FROM order_data 

SELECT C.id, C.name, D.value, D.attribute 
FROM customers C 
JOIN ( 
  SELECT customer_id, attribute, value 
  FROM ( 
    SELECT customer_id, order_date, total 
    FROM order_data 
  ) AS SourceTable 
  UNPIVOT ( 
    value 
    FOR attribute IN (order_date, total) 
  ) AS UnpivotTable 
) D 
ON C.id = D.customer_id 
ORDER BY C.id, D.attribute 

DROP TABLE customers 

DROP TABLE order_data 

SELECT E.id, E.name, D.value, D.attribute 
FROM employees E 
JOIN ( 
  SELECT id, attribute, value 
  FROM ( 
    SELECT id, salary, bonus, overtime 
    FROM employee_data 
  ) AS SourceTable 
  UNPIVOT ( 
    value 
    FOR attribute IN (salary, bonus, overtime) 
  ) AS UnpivotTable 
) D 
ON E.id = D.id 
ORDER BY E.id, D.attribute 

SELECT * FROM employees 

SELECT * FROM employee_data 

SELECT E.id, E.name, D.value, D.attribute 
FROM employees E 
JOIN ( 
  SELECT id, attribute, value 
  FROM ( 
    SELECT id, salary, bonus, overtime 
    FROM employee_data 
  ) AS SourceTable 
  UNPIVOT ( 
    value 
    FOR attribute IN (salary, bonus, overtime) 
  ) AS UnpivotTable 
) D 
ON E.id = D.id 
ORDER BY E.id, D.attribute