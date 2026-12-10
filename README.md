SQL Practice: Employee Database and Query Examples
A collection of SQL practice commands covering database creation, table management, data manipulation, filtering, aggregation, joins, subqueries, window functions, date operations, constraints, and basic product/customer tables.

The examples are primarily written in a PostgreSQL style (for example, ::date, INTERVAL, TO_CHAR, window functions, and pg_terminate_backend). Some commands use syntax from other database systems, so the notes below explain the changes needed for PostgreSQL.
Important: The original material is a practice notebook assembled over multiple sessions. It contains repeated statements, alternative versions of queries, inconsistent table names, and a few incomplete or invalid commands. It should not be run from top to bottom as one script without checking the notes in this README.

1. Topics covered
- Creating and connecting to databases
- Creating, viewing, altering, renaming, and dropping tables
- Inserting, updating, and deleting records
- Selecting columns and filtering rows with WHERE, IN, OR, BETWEEN, and LIKE
- Aggregate functions: SUM, AVG, MAX, MIN, and COUNT
- Grouping and filtering groups with GROUP BY and HAVING
- Sorting and limiting results with ORDER BY, LIMIT, and OFFSET
- Subqueries, including correlated subqueries
- Inner, left, right, self, and cross joins
- Salary-grade range joins
- Window functions: RANK() and DENSE_RANK()
- Common table expressions (CTEs)
- Conditional output with CASE
- Text functions such as CONCAT and CONCAT_WS
- Date and time functions
- Table constraints: primary key, foreign key, CHECK, DEFAULT, and UNIQUE
- Basic customer and product table creation
2. Database setup
The original commands begin with:
CREATE DATABASE employees;
For PostgreSQL, connect to the new database using your SQL client (pgAdmin, DBeaver, psql, etc.). The command USE employees; is not PostgreSQL syntax; it is used by systems such as MySQL.

In psql, connect with:
\c employees
You can also select the employees database from the connection/database selector in a graphical SQL client.
3. Main tables in the practice examples
The code creates several separate practice tables. Their roles are summarized below.
Table	Main columns	Purpose
emp	empno, ename, deptno, sal, later job, address	Main employee practice table for filtering, aggregates, joins, subqueries, and ranking
dept	deptno, dname, loc	Department information joined with emp
salgrade	grade, losal, hisal	Salary bands used to assign salary grades
girls	firnam, lasnam, empno, deptno, sal	Separate sample employee/person table for text and salary queries
works	deptno, works	Small table used to practise joins
product	product_id, product_name	Product data for a cross join example
colours	colour_no, colour_name	Colour data for a cross join example
employee	empno, ename, job, mgr, hiredate, sal, comm, deptno	Classic employee dataset for SQL exercises
department	deptno, dname, loc	Department table paired with employee
salgrades	grade, losal, hisal	Salary ranges paired with the employee dataset
dept1	deptno, dname	Department table for primary-key and foreign-key practice
emp1	empno, deptno, ename, sal, city, email	Employee table demonstrating constraints
student	roll, sec, city, aadhaar_no, sal	Table intended for composite-key and constraint practice
customer_data	customer_id, name, email, address, contact	Customer-table structure practice
products_data	product_id, name, price, stock, category	Product-table structure practice


Some later commands refer to tables such as boy, emp2, employe, or employees that are not consistently created in the supplied code. Check that the table exists and that its name is spelled exactly as intended before running those statements.
4. Basic table operations
Create a table
CREATE TABLE emp (
    empno  INTEGER,
    ename  VARCHAR(35),
    deptno INTEGER,
    sal    INTEGER
);
Insert records
INSERT INTO emp (empno, ename, deptno, sal)
VALUES
    (1, 'a', 10, 55000),
    (2, 'b', 20, 45000),
    (3, 'c', 30, 65000);
It is good practice to specify the column names in an INSERT statement. This makes the statement clearer and less sensitive to changes in table structure.
View records
SELECT * FROM emp;
Update records
UPDATE emp
SET sal = 80000
WHERE empno = 6;
Delete selected records
DELETE FROM emp
WHERE deptno = 10;
Always check the WHERE condition before executing UPDATE or DELETE. Without a WHERE clause, every row in the table is affected.
Alter a table
ALTER TABLE emp ADD COLUMN job VARCHAR(35);
ALTER TABLE emp DROP COLUMN address;
ALTER TABLE emp RENAME TO employees;
Run only the alteration that matches the table's current structure. For example, dropping a column that does not exist will produce an error unless IF EXISTS is used.
5. Filtering, sorting, and limiting
Examples:
-- Employees in department 10
SELECT *
FROM emp
WHERE deptno = 10;

-- Employees in either department 10 or 20
SELECT *
FROM emp
WHERE deptno IN (10, 20);

-- Salary within an inclusive range
SELECT *
FROM emp
WHERE sal BETWEEN 50000 AND 60000;

-- Names beginning with A
SELECT *
FROM employee
WHERE ename LIKE 'A%';

-- Names with L as the second character
SELECT *
FROM employee
WHERE ename LIKE '_L%';

-- Highest salaries first
SELECT *
FROM emp
ORDER BY sal DESC;

-- First five rows after sorting
SELECT *
FROM emp
ORDER BY sal DESC
LIMIT 5;
LIKE patterns: % represents zero or more characters, while _ represents exactly one character.
6. Aggregate functions and grouping
SELECT SUM(sal) AS total_salary FROM emp;
SELECT AVG(sal) AS average_salary FROM emp;
SELECT MAX(sal) AS maximum_salary FROM emp;
SELECT MIN(sal) AS minimum_salary FROM emp;
SELECT COUNT(*) AS employee_count FROM emp;
Department-wise salary and employee count:
SELECT deptno, SUM(sal) AS total_salary
FROM emp
GROUP BY deptno
ORDER BY deptno;

SELECT deptno, COUNT(*) AS employee_count
FROM emp
GROUP BY deptno
ORDER BY deptno;
Use HAVING to filter aggregated groups:
SELECT deptno, COUNT(*) AS employee_count
FROM emp
GROUP BY deptno
HAVING COUNT(*) > 2;
WHERE filters individual rows before grouping; HAVING filters groups after aggregation.
7. Joins
Employee and department
SELECT e.empno, e.ename, e.deptno, d.dname, d.loc
FROM emp AS e
JOIN dept AS d
  ON e.deptno = d.deptno;
Salary-grade join
A salary belongs to a grade when it falls within that grade's lower and upper salary limits:
SELECT e.empno, e.ename, e.sal, s.grade
FROM emp AS e
JOIN salgrade AS s
  ON e.sal BETWEEN s.losal AND s.hisal;
Left and right joins
SELECT e.*, d.*
FROM emp AS e
LEFT JOIN dept AS d
  ON e.deptno = d.deptno;

SELECT e.*, d.*
FROM emp AS e
RIGHT JOIN dept AS d
  ON e.deptno = d.deptno;
A left join keeps every row from the left table; a right join keeps every row from the right table. Unmatched columns from the other table are returned as NULL.
Self join: employees with the same job
SELECT e1.ename AS employee_1,
       e2.ename AS employee_2,
       e1.job
FROM emp AS e1
JOIN emp AS e2
  ON e1.job = e2.job
 AND e1.empno < e2.empno;
The < condition avoids returning each employee pair twice and avoids matching an employee with themself.
Cross join
SELECT p.product_id, p.product_name,
       c.colour_no, c.colour_name
FROM product AS p
CROSS JOIN colours AS c;
A cross join returns every possible combination of rows from the two tables.
8. Subqueries
Examples using the emp table:
-- Employees earning more than employee 7
SELECT ename
FROM emp
WHERE sal > (SELECT sal FROM emp WHERE empno = 7);

-- Highest-paid employee(s) in department 10
SELECT *
FROM emp
WHERE deptno = 10
  AND sal = (SELECT MAX(sal) FROM emp WHERE deptno = 10);

-- Employees earning more than the overall average salary
SELECT *
FROM emp
WHERE sal > (SELECT AVG(sal) FROM emp);

-- Employees earning more than their own department's average
SELECT e1.empno, e1.ename, e1.deptno, e1.sal
FROM emp AS e1
WHERE e1.sal > (
    SELECT AVG(e2.sal)
    FROM emp AS e2
    WHERE e2.deptno = e1.deptno
);
The last example is a correlated subquery because the inner query refers to the current row of the outer query.
9. Window functions and ranking
-- Overall salary rank
SELECT empno, ename, deptno, sal,
       RANK() OVER (ORDER BY sal DESC) AS salary_rank
FROM emp;

-- Salary rank within each department
SELECT empno, ename, deptno, sal,
       RANK() OVER (
           PARTITION BY deptno
           ORDER BY sal DESC
       ) AS department_rank
FROM emp;

-- Dense rank within each department
SELECT empno, ename, deptno, sal,
       DENSE_RANK() OVER (
           PARTITION BY deptno
           ORDER BY sal DESC
       ) AS department_dense_rank
FROM emp;

-- Second- and third-ranked employees in each department
SELECT empno, ename, deptno, sal, salary_rank
FROM (
    SELECT empno, ename, deptno, sal,
           RANK() OVER (
               PARTITION BY deptno
               ORDER BY sal DESC
           ) AS salary_rank
    FROM emp
) AS ranked_employees
WHERE salary_rank IN (2, 3);
Difference between the ranking functions:
- ROW_NUMBER() assigns a unique sequential number to each row.
- RANK() gives tied rows the same rank and leaves gaps after ties.
- DENSE_RANK() gives tied rows the same rank without leaving gaps.
Do not put PARTITION BY 'deptno' in quotes. That partitions by the constant text value rather than by the department column. Use PARTITION BY deptno.

A window-function alias generally cannot be filtered in the same query block's WHERE clause. Put the window query in a subquery or CTE, then filter the resulting rank in the outer query.
10. Common table expressions (CTEs)
Example: calculate each department's average salary, then find the largest departmental average.
WITH department_averages AS (
    SELECT deptno, AVG(sal) AS avg_salary
    FROM emp
    GROUP BY deptno
)
SELECT ROUND(MAX(avg_salary)::numeric, 2) AS maximum_department_average
FROM department_averages;
A CTE is introduced with WITH and is available to the statement immediately following it. The CTE and the query that uses it belong in the same SQL statement.
11. CASE expressions
SELECT empno, ename, sal,
       CASE
           WHEN sal < 15000 THEN 'Low salary'
           WHEN sal BETWEEN 15000 AND 25000 THEN 'Medium salary'
           ELSE 'High salary'
       END AS salary_category
FROM emp;
The conditions are evaluated in order. The ELSE branch handles rows that do not match an earlier condition.
12. Date and time functions (PostgreSQL)
-- Current date
SELECT CURRENT_DATE;

-- Current date minus five months
SELECT (CURRENT_DATE - INTERVAL '5 months')::date;

-- Current date plus five years
SELECT (CURRENT_DATE + INTERVAL '5 years')::date;

-- Extract day, month, and year
SELECT EXTRACT(DAY FROM CURRENT_DATE) AS day_number;
SELECT EXTRACT(MONTH FROM CURRENT_DATE) AS month_number;
SELECT EXTRACT(YEAR FROM CURRENT_DATE) AS year_number;

-- Format the current date
SELECT TO_CHAR(CURRENT_DATE, 'DD') AS day_of_month;
SELECT TO_CHAR(CURRENT_DATE, 'Day') AS day_name;

-- Name of the weekday for a particular date
SELECT TO_CHAR(DATE '2004-03-21', 'FMDay') AS weekday_name;
PostgreSQL date formatting uses format patterns such as DD, MM, YYYY, and Day. FMDay removes the padding spaces that Day may add.
13. Constraints
The dept1 and emp1 examples demonstrate relational constraints.
CREATE TABLE dept1 (
    deptno INTEGER PRIMARY KEY,
    dname  VARCHAR(35)
);

CREATE TABLE emp1 (
    empno  INTEGER PRIMARY KEY,
    deptno INTEGER REFERENCES dept1(deptno)
                   CHECK (deptno IN (10, 20, 30)),
    ename  VARCHAR(40) CHECK (ename = UPPER(ename)),
    sal    INTEGER CHECK (sal > 0),
    city   VARCHAR(40) DEFAULT 'Kolkata',
    email  VARCHAR(50) UNIQUE
);
Constraint	Purpose
PRIMARY KEY	Uniquely identifies each row; values cannot be NULL
FOREIGN KEY / REFERENCES	Ensures a referenced value exists in the parent table
CHECK	Requires a row value to satisfy a condition
DEFAULT	Supplies a value when an insert omits that column
UNIQUE	Prevents duplicate values in the constrained column or column set


The student table in the original notes appears intended to demonstrate a composite primary key. A corrected PostgreSQL version is:
CREATE TABLE student (
    roll       INTEGER,
    sec        CHAR(1) CHECK (sec IN ('A', 'B', 'C')),
    city       VARCHAR(25) DEFAULT 'Kolkata',
    aadhaar_no CHAR(18) UNIQUE,
    sal        INTEGER,
    PRIMARY KEY (roll, sec)
);
14. Text functions
-- Join first and last names with an underscore
SELECT CONCAT(firnam, '_', lasnam) AS full_name
FROM girls;

-- Join names with a space
SELECT CONCAT_WS(' ', firnam, lasnam) AS full_name
FROM girls;
CONCAT_WS means “concatenate with separator.” The first argument is the separator used between the remaining arguments.
15. Important corrections to the original SQL notes
Review these issues before executing the original statements:
1. Database connection: USE employees; is not valid in PostgreSQL. Create the database, then connect to it through the client or use \c employees in psql.
2. Incorrect grouping expressions: GROUP BY deptno=20 groups by a Boolean expression. Use WHERE deptno = 20 when selecting one department, or GROUP BY deptno for all departments.
3. Incorrect aggregate filters: HAVING COUNT(*) > 40 means more than 40 rows in a group; it does not mean department number 40. To select department 40, use WHERE deptno = 40.
4. Window partitioning: PARTITION BY 'deptno' uses a text constant. Use PARTITION BY deptno.
5. Window alias in WHERE: A window alias such as rank cannot normally be used in the same query block's WHERE clause. Wrap the ranking query in a subquery or CTE.
6. Incomplete SELECT statements: Statements such as SELECT FROM (...) must include a select list, for example SELECT * FROM (...) AS q.
7. Misspelled or inconsistent names: The notes alternate among employee, employe, employees, emp, dept, and department. Use the exact table name that was actually created. Column names such as firnam, firname, ename, name, sal, and salary are not interchangeable.
8. Nonexistent tables/columns: Statements refer to boy, emp2, age, wmpno, work, empid, fname, and other names that are not consistently defined. Create the relevant table/column or correct the reference before execution.
9. Typos in commands: Examples include to-day(...), cahr, constaint, ass, desingner, and haker. Correct the spelling and use valid SQL syntax.
10. Invalid BETWEEN syntax: Use sal BETWEEN 30000 AND 50000, not sal BETWEEN (50000 AND 30000).
11. Salary-grade join direction: To match a salary to a salary band, use sal BETWEEN losal AND hisal. A condition such as sal > losal alone can match one employee to several salary grades.
12. Insert column counts: When using INSERT INTO table VALUES (...), supply exactly one value for every table column in the correct order. Prefer an explicit column list.
13. Missing semicolons: End each complete SQL statement with a semicolon. A few statements in the supplied notes are missing one.
14. Dangerous destructive statements: DROP TABLE, DROP DATABASE, and broad DELETE or UPDATE commands can permanently remove or change data. Confirm the target and take a backup before running them.
15. UPDATE boy and similar statements: The original notes contain an update against boy, although the shown table is girls. Verify the intended table name.
16. Second-highest salary: ORDER BY sal DESC OFFSET 1 LIMIT 1 returns the second row, not necessarily the second distinct salary. To find the second distinct salary, use DENSE_RANK() over descending salary and filter for rank 2.
17. Quote strings correctly: In PostgreSQL, use single quotes for text values, such as 'High Salary'. Double quotes are for identifiers, such as column or table names.
18. Table and column changes: An ALTER TABLE command only works if the named table and column are present in the database at that point in your session.
Correct examples for two common mistakes
Department 20's total salary:
SELECT deptno, SUM(sal) AS total_salary
FROM emp
WHERE deptno = 20
GROUP BY deptno;
Number of employees in department 20:
SELECT deptno, COUNT(*) AS employee_count
FROM emp
WHERE deptno = 20
GROUP BY deptno;
Second-highest distinct salary:
SELECT empno, ename, sal
FROM (
    SELECT empno, ename, sal,
           DENSE_RANK() OVER (ORDER BY sal DESC) AS salary_rank
    FROM emp
) AS ranked
WHERE salary_rank = 2;
16. Suggested practice sequence
For easier learning, practise the statements in this order:
1. Create the database and connect to it.
2. Create dept, salgrade, and emp tables.
3. Insert sample department, salary-grade, and employee records.
4. Practise SELECT, WHERE, LIKE, IN, BETWEEN, ORDER BY, and LIMIT.
5. Practise aggregate functions with GROUP BY and HAVING.
6. Practise joins, including salary-grade range joins and self joins.
7. Practise scalar, multi-row, and correlated subqueries.
8. Practise RANK() and DENSE_RANK() with subqueries or CTEs.
9. Practise CASE, text functions, and date functions.
10. Practise constraints and table alterations on separate test tables.
17. Safety and data-management notes
- Use a practice database rather than a production database.
- Before an UPDATE or DELETE, run a SELECT with the same WHERE condition to check which rows will be affected.
- Use transactions for changes that should be reviewed before being committed:
BEGIN;

UPDATE emp
SET sal = 80000
WHERE empno = 6;

-- Check the result before making it permanent
SELECT * FROM emp WHERE empno = 6;

-- Use COMMIT to save, or ROLLBACK to undo
-- COMMIT;
-- ROLLBACK;
- Do not execute DROP DATABASE employees; unless you intentionally want to delete the entire practice database.
Purpose: This README documents the topics and intended use of the supplied SQL practice notes. It is a learning reference, not a guarantee that every statement in the original notebook will execute unchanged.
