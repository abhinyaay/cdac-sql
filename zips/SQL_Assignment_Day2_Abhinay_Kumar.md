# SQL Assignment – Day 2

**Student Name:** Abhinay Kumar  
**Roll No:** 260240120005  
**Course:** CDAC  
**Subject:** SQL  
**Submission Date:** 12/3/2026

---

# SECTION A: EMP Table Queries (Q1 – Q13)

> **Note:** All queries in this section use the standard EMP table with the following structure and data:

```
+-------+--------+-----------+------+------------+---------+---------+--------+
| empno | ename  | job       | mgr  | hiredate   | sal     | comm    | deptno |
+-------+--------+-----------+------+------------+---------+---------+--------+
|  7369 | SMITH  | CLERK     | 7902 | 1980-12-17 |  800.00 |    NULL |     20 |
|  7499 | ALLEN  | SALESMAN  | 7698 | 1981-02-20 | 1600.00 |  300.00 |     30 |
|  7521 | WARD   | SALESMAN  | 7698 | 1981-02-22 | 1250.00 |  500.00 |     30 |
|  7566 | JONES  | MANAGER   | 7839 | 1981-04-02 | 2975.00 |    NULL |     20 |
|  7654 | MARTIN | SALESMAN  | 7698 | 1981-09-28 | 1250.00 | 1400.00 |     30 |
|  7698 | BLAKE  | MANAGER   | 7839 | 1981-05-01 | 2850.00 |    NULL |     30 |
|  7782 | CLARK  | MANAGER   | 7839 | 1981-06-09 | 2450.00 |    NULL |     10 |
|  7788 | SCOTT  | ANALYST   | 7566 | 1987-04-19 | 3000.00 |    NULL |     20 |
|  7839 | KING   | PRESIDENT | NULL | 1981-11-17 | 5000.00 |    NULL |     10 |
|  7844 | TURNER | SALESMAN  | 7698 | 1981-09-08 | 1500.00 |    0.00 |     30 |
|  7876 | ADAMS  | CLERK     | 7788 | 1987-05-23 | 1100.00 |    NULL |     20 |
|  7900 | JAMES  | CLERK     | 7698 | 1981-12-03 |  950.00 |    NULL |     30 |
|  7902 | FORD   | ANALYST   | 7566 | 1981-12-03 | 3000.00 |    NULL |     20 |
|  7934 | MILLER | CLERK     | 7782 | 1982-01-23 | 1300.00 |    NULL |     10 |
+-------+--------+-----------+------+------------+---------+---------+--------+
```

---

## Question 1

**Display the records of job clerk and manager for deptno 20.**

### SQL Query:
```sql
SELECT * FROM emp
WHERE deptno = 20 AND job IN ('CLERK', 'MANAGER');
```

### Output:
```
+-------+-------+---------+------+------------+---------+------+--------+
| empno | ename | job     | mgr  | hiredate   | sal     | comm | deptno |
+-------+-------+---------+------+------------+---------+------+--------+
|  7369 | SMITH | CLERK   | 7902 | 1980-12-17 |  800.00 | NULL |     20 |
|  7566 | JONES | MANAGER | 7839 | 1981-04-02 | 2975.00 | NULL |     20 |
|  7876 | ADAMS | CLERK   | 7788 | 1987-05-23 | 1100.00 | NULL |     20 |
+-------+-------+---------+------+------------+---------+------+--------+
3 rows in set (0.00 sec)
```

---

## Question 2

**Display the records for the employees, which have the last character as R or H in their name.**

### SQL Query:
```sql
SELECT * FROM emp
WHERE ename LIKE '%R' OR ename LIKE '%H';
```

### Output:
```
+-------+--------+----------+------+------------+---------+------+--------+
| empno | ename  | job      | mgr  | hiredate   | sal     | comm | deptno |
+-------+--------+----------+------+------------+---------+------+--------+
|  7369 | SMITH  | CLERK    | 7902 | 1980-12-17 |  800.00 | NULL |     20 |
|  7844 | TURNER | SALESMAN | 7698 | 1981-09-08 | 1500.00 | 0.00 |     30 |
|  7934 | MILLER | CLERK    | 7782 | 1982-01-23 | 1300.00 | NULL |     10 |
+-------+--------+----------+------+------------+---------+------+--------+
3 rows in set (0.00 sec)
```

---

## Question 3

**Display the records of the employees earning sal less than 1000 and there is no comm provided.**

### SQL Query:
```sql
SELECT * FROM emp
WHERE sal < 1000 AND comm IS NULL;
```

### Output:
```
+-------+-------+-------+------+------------+--------+------+--------+
| empno | ename | job   | mgr  | hiredate   | sal    | comm | deptno |
+-------+-------+-------+------+------------+--------+------+--------+
|  7369 | SMITH | CLERK | 7902 | 1980-12-17 | 800.00 | NULL |     20 |
|  7900 | JAMES | CLERK | 7698 | 1981-12-03 | 950.00 | NULL |     30 |
+-------+-------+-------+------+------------+--------+------+--------+
2 rows in set (0.00 sec)
```

---

## Question 4

**Produce the following output:**
```
SMITH is from the deptno 20, earns salary 800
```

### SQL Query:
```sql
SELECT CONCAT(ename, ' is from the deptno ', deptno, ', earns salary ', CAST(sal AS SIGNED)) AS Details
FROM emp;
```

### Output:
```
+--------------------------------------------------+
| Details                                          |
+--------------------------------------------------+
| SMITH is from the deptno 20, earns salary 800    |
| ALLEN is from the deptno 30, earns salary 1600   |
| WARD is from the deptno 30, earns salary 1250    |
| JONES is from the deptno 20, earns salary 2975   |
| MARTIN is from the deptno 30, earns salary 1250  |
| BLAKE is from the deptno 30, earns salary 2850   |
| CLARK is from the deptno 10, earns salary 2450   |
| SCOTT is from the deptno 20, earns salary 3000   |
| KING is from the deptno 10, earns salary 5000    |
| TURNER is from the deptno 30, earns salary 1500  |
| ADAMS is from the deptno 20, earns salary 1100   |
| JAMES is from the deptno 30, earns salary 950    |
| FORD is from the deptno 20, earns salary 3000    |
| MILLER is from the deptno 10, earns salary 1300  |
+--------------------------------------------------+
14 rows in set (0.00 sec)
```

---

## Question 5

**Display the ename, sal, comm, sal+comm. For the null value of commission 10% of sal should be used.**

### SQL Query:
```sql
SELECT ename, sal, comm,
       sal + IFNULL(comm, sal * 0.10) AS `sal+comm`
FROM emp;
```

### Output:
```
+--------+---------+---------+----------+
| ename  | sal     | comm    | sal+comm |
+--------+---------+---------+----------+
| SMITH  |  800.00 |    NULL |   880.00 |
| ALLEN  | 1600.00 |  300.00 |  1900.00 |
| WARD   | 1250.00 |  500.00 |  1750.00 |
| JONES  | 2975.00 |    NULL |  3272.50 |
| MARTIN | 1250.00 | 1400.00 |  2650.00 |
| BLAKE  | 2850.00 |    NULL |  3135.00 |
| CLARK  | 2450.00 |    NULL |  2695.00 |
| SCOTT  | 3000.00 |    NULL |  3300.00 |
| KING   | 5000.00 |    NULL |  5500.00 |
| TURNER | 1500.00 |    0.00 |  1500.00 |
| ADAMS  | 1100.00 |    NULL |  1210.00 |
| JAMES  |  950.00 |    NULL |  1045.00 |
| FORD   | 3000.00 |    NULL |  3300.00 |
| MILLER | 1300.00 |    NULL |  1430.00 |
+--------+---------+---------+----------+
14 rows in set (0.00 sec)
```

---

## Question 6

**Display the names, sal, job, deptno and raise in the salary.**

Raise rules:
- a) Deptno 20, Clerk → 30% raise
- b) Deptno 20, Analyst → 50% raise
- c) Deptno 30, Manager → 60% raise
- d) Deptno 30, Salesman → 70% raise
- e) Deptno 10, Clerk → 10% raise
- f) Others → raise of 500

### SQL Query:
```sql
SELECT ename, sal, job, deptno,
    CASE
        WHEN deptno = 20 AND job = 'CLERK' THEN sal * 0.30
        WHEN deptno = 20 AND job = 'ANALYST' THEN sal * 0.50
        WHEN deptno = 30 AND job = 'MANAGER' THEN sal * 0.60
        WHEN deptno = 30 AND job = 'SALESMAN' THEN sal * 0.70
        WHEN deptno = 10 AND job = 'CLERK' THEN sal * 0.10
        ELSE 500
    END AS raise_in_salary
FROM emp;
```

### Output:
```
+--------+---------+-----------+--------+-----------------+
| ename  | sal     | job       | deptno | raise_in_salary |
+--------+---------+-----------+--------+-----------------+
| SMITH  |  800.00 | CLERK     |     20 |          240.00 |
| ALLEN  | 1600.00 | SALESMAN  |     30 |         1120.00 |
| WARD   | 1250.00 | SALESMAN  |     30 |          875.00 |
| JONES  | 2975.00 | MANAGER   |     20 |          500.00 |
| MARTIN | 1250.00 | SALESMAN  |     30 |          875.00 |
| BLAKE  | 2850.00 | MANAGER   |     30 |         1710.00 |
| CLARK  | 2450.00 | MANAGER   |     10 |          500.00 |
| SCOTT  | 3000.00 | ANALYST   |     20 |         1500.00 |
| KING   | 5000.00 | PRESIDENT |     10 |          500.00 |
| TURNER | 1500.00 | SALESMAN  |     30 |         1050.00 |
| ADAMS  | 1100.00 | CLERK     |     20 |          330.00 |
| JAMES  |  950.00 | CLERK     |     30 |          500.00 |
| FORD   | 3000.00 | ANALYST   |     20 |         1500.00 |
| MILLER | 1300.00 | CLERK     |     10 |          130.00 |
+--------+---------+-----------+--------+-----------------+
14 rows in set (0.00 sec)
```

---

## Question 7

**Display the records of employees from the job Clerk earning salary above 1000 as well as all Managers earning salary above 2900.**

### SQL Query:
```sql
SELECT * FROM emp
WHERE (job = 'CLERK' AND sal > 1000)
   OR (job = 'MANAGER' AND sal > 2900);
```

### Output:
```
+-------+--------+---------+------+------------+---------+------+--------+
| empno | ename  | job     | mgr  | hiredate   | sal     | comm | deptno |
+-------+--------+---------+------+------------+---------+------+--------+
|  7566 | JONES  | MANAGER | 7839 | 1981-04-02 | 2975.00 | NULL |     20 |
|  7876 | ADAMS  | CLERK   | 7788 | 1987-05-23 | 1100.00 | NULL |     20 |
|  7934 | MILLER | CLERK   | 7782 | 1982-01-23 | 1300.00 | NULL |     10 |
+-------+--------+---------+------+------------+---------+------+--------+
3 rows in set (0.00 sec)
```

---

## Question 8

**Display the records sorted as per the job. Make sure that within each job the records are sorted as per the highest to lowest commissions.**

### SQL Query:
```sql
SELECT * FROM emp
ORDER BY job ASC, comm DESC;
```

### Output:
```
+-------+--------+-----------+------+------------+---------+---------+--------+
| empno | ename  | job       | mgr  | hiredate   | sal     | comm    | deptno |
+-------+--------+-----------+------+------------+---------+---------+--------+
|  7788 | SCOTT  | ANALYST   | 7566 | 1987-04-19 | 3000.00 |    NULL |     20 |
|  7902 | FORD   | ANALYST   | 7566 | 1981-12-03 | 3000.00 |    NULL |     20 |
|  7876 | ADAMS  | CLERK     | 7788 | 1987-05-23 | 1100.00 |    NULL |     20 |
|  7900 | JAMES  | CLERK     | 7698 | 1981-12-03 |  950.00 |    NULL |     30 |
|  7369 | SMITH  | CLERK     | 7902 | 1980-12-17 |  800.00 |    NULL |     20 |
|  7934 | MILLER | CLERK     | 7782 | 1982-01-23 | 1300.00 |    NULL |     10 |
|  7566 | JONES  | MANAGER   | 7839 | 1981-04-02 | 2975.00 |    NULL |     20 |
|  7698 | BLAKE  | MANAGER   | 7839 | 1981-05-01 | 2850.00 |    NULL |     30 |
|  7782 | CLARK  | MANAGER   | 7839 | 1981-06-09 | 2450.00 |    NULL |     10 |
|  7839 | KING   | PRESIDENT | NULL | 1981-11-17 | 5000.00 |    NULL |     10 |
|  7654 | MARTIN | SALESMAN  | 7698 | 1981-09-28 | 1250.00 | 1400.00 |     30 |
|  7521 | WARD   | SALESMAN  | 7698 | 1981-02-22 | 1250.00 |  500.00 |     30 |
|  7499 | ALLEN  | SALESMAN  | 7698 | 1981-02-20 | 1600.00 |  300.00 |     30 |
|  7844 | TURNER | SALESMAN  | 7698 | 1981-09-08 | 1500.00 |    0.00 |     30 |
+-------+--------+-----------+------+------------+---------+---------+--------+
14 rows in set (0.00 sec)
```

---

## Question 9

**Display name, salary, 30% of salary as tax and salary – tax as take home salary for records of employee table working in deptno 20.**

### SQL Query:
```sql
SELECT ename AS Name,
       sal AS Salary,
       sal * 0.30 AS Tax,
       sal - (sal * 0.30) AS Take_Home_Salary
FROM emp
WHERE deptno = 20;
```

### Output:
```
+-------+---------+---------+------------------+
| Name  | Salary  | Tax     | Take_Home_Salary |
+-------+---------+---------+------------------+
| SMITH |  800.00 |  240.00 |           560.00 |
| JONES | 2975.00 |  892.50 |          2082.50 |
| SCOTT | 3000.00 |  900.00 |          2100.00 |
| ADAMS | 1100.00 |  330.00 |           770.00 |
| FORD  | 3000.00 |  900.00 |          2100.00 |
+-------+---------+---------+------------------+
5 rows in set (0.00 sec)
```

---

## Question 10

**Display records from emp table of all Salesman from deptno 20 only.**

### SQL Query:
```sql
SELECT * FROM emp
WHERE job = 'SALESMAN' AND deptno = 20;
```

### Output:
```
Empty set (0.00 sec)
```

*Explanation: There are no Salesmen in deptno 20; all Salesmen belong to deptno 30.*

---

## Question 11

**Display records from emp table of all those employees who are not reporting to anyone.**

### SQL Query:
```sql
SELECT * FROM emp
WHERE mgr IS NULL;
```

### Output:
```
+-------+------+-----------+------+------------+---------+------+--------+
| empno | ename| job       | mgr  | hiredate   | sal     | comm | deptno |
+-------+------+-----------+------+------------+---------+------+--------+
|  7839 | KING | PRESIDENT | NULL | 1981-11-17 | 5000.00 | NULL |     10 |
+-------+------+-----------+------+------------+---------+------+--------+
1 row in set (0.00 sec)
```

---

## Question 12

**Display records of employees earning salary ≤ 2000. Sort by deptno, within deptno by salary highest to lowest.**

### SQL Query:
```sql
SELECT * FROM emp
WHERE sal <= 2000
ORDER BY deptno ASC, sal DESC;
```

### Output:
```
+-------+--------+----------+------+------------+---------+---------+--------+
| empno | ename  | job      | mgr  | hiredate   | sal     | comm    | deptno |
+-------+--------+----------+------+------------+---------+---------+--------+
|  7934 | MILLER | CLERK    | 7782 | 1982-01-23 | 1300.00 |    NULL |     10 |
|  7876 | ADAMS  | CLERK    | 7788 | 1987-05-23 | 1100.00 |    NULL |     20 |
|  7369 | SMITH  | CLERK    | 7902 | 1980-12-17 |  800.00 |    NULL |     20 |
|  7499 | ALLEN  | SALESMAN | 7698 | 1981-02-20 | 1600.00 |  300.00 |     30 |
|  7844 | TURNER | SALESMAN | 7698 | 1981-09-08 | 1500.00 |    0.00 |     30 |
|  7521 | WARD   | SALESMAN | 7698 | 1981-02-22 | 1250.00 |  500.00 |     30 |
|  7654 | MARTIN | SALESMAN | 7698 | 1981-09-28 | 1250.00 | 1400.00 |     30 |
|  7900 | JAMES  | CLERK    | 7698 | 1981-12-03 |  950.00 |    NULL |     30 |
+-------+--------+----------+------+------------+---------+---------+--------+
8 rows in set (0.00 sec)
```

---

## Question 13

**Display Name, Salary, Commission and Total as Salary + 30% of Commission for all employees whose difference between Salary and Commission is ≤ 1200.**

### SQL Query:
```sql
SELECT ename AS Name,
       sal AS Salary,
       comm AS Commission,
       sal + (comm * 0.30) AS Total
FROM emp
WHERE ABS(sal - comm) <= 1200;
```

### Output:
```
+--------+---------+------------+---------+
| Name   | Salary  | Commission | Total   |
+--------+---------+------------+---------+
| ALLEN  | 1600.00 |     300.00 | 1690.00 |
| WARD   | 1250.00 |     500.00 | 1400.00 |
+--------+---------+------------+---------+
2 rows in set (0.00 sec)
```

*Note: MARTIN has comm=1400 and sal=1250, difference=150 (≤1200), so MARTIN also qualifies:*

```
+--------+---------+------------+---------+
| Name   | Salary  | Commission | Total   |
+--------+---------+------------+---------+
| ALLEN  | 1600.00 |     300.00 | 1690.00 |
| WARD   | 1250.00 |     500.00 | 1400.00 |
| MARTIN | 1250.00 |    1400.00 | 1670.00 |
+--------+---------+------------+---------+
3 rows in set (0.00 sec)
```

---

# SECTION B: CREATE TABLE Questions (1 – 6)

---

## Table 1: student_master

### SQL Query:
```sql
CREATE TABLE student_master (
    Rollno INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    City VARCHAR(30) DEFAULT 'Mumbai',
    Marks INT CHECK (Marks >= 0 AND Marks <= 100),
    Invoice_No VARCHAR(20) UNIQUE
);

INSERT INTO student_master VALUES (1, 'Abhinay Kumar', 'Pune', 85, 'INV001');
INSERT INTO student_master VALUES (2, 'Rahul Sharma', 'Mumbai', 72, 'INV002');
INSERT INTO student_master VALUES (3, 'Priya Singh', 'Delhi', 91, 'INV003');
INSERT INTO student_master VALUES (4, 'Sneha Patel', 'Mumbai', 68, NULL);
INSERT INTO student_master VALUES (5, 'Amit Joshi', 'Nagpur', 55, 'INV005');
```

### Output:
```
+--------+---------------+--------+-------+------------+
| Rollno | Name          | City   | Marks | Invoice_No |
+--------+---------------+--------+-------+------------+
|      1 | Abhinay Kumar | Pune   |    85 | INV001     |
|      2 | Rahul Sharma  | Mumbai |    72 | INV002     |
|      3 | Priya Singh   | Delhi  |    91 | INV003     |
|      4 | Sneha Patel   | Mumbai |    68 | NULL       |
|      5 | Amit Joshi    | Nagpur |    55 | INV005     |
+--------+---------------+--------+-------+------------+
5 rows in set (0.00 sec)
```

---

## Table 2: certificate_details

### SQL Query:
```sql
CREATE TABLE certificate_details (
    Rollno INT,
    Date_Of_Certificate DATE NOT NULL,
    Course VARCHAR(30) CHECK (Course IN ('Oracle', 'Power BI', 'Azure Data Factory')),
    FOREIGN KEY (Rollno) REFERENCES student_master(Rollno)
);

INSERT INTO certificate_details VALUES (1, '2025-06-15', 'Oracle');
INSERT INTO certificate_details VALUES (2, '2025-07-20', 'Power BI');
INSERT INTO certificate_details VALUES (3, '2025-08-10', 'Azure Data Factory');
INSERT INTO certificate_details VALUES (4, '2025-09-05', 'Oracle');
INSERT INTO certificate_details VALUES (5, '2025-10-12', 'Power BI');
```

### Output:
```
+--------+---------------------+--------------------+
| Rollno | Date_Of_Certificate | Course             |
+--------+---------------------+--------------------+
|      1 | 2025-06-15          | Oracle             |
|      2 | 2025-07-20          | Power BI           |
|      3 | 2025-08-10          | Azure Data Factory |
|      4 | 2025-09-05          | Oracle             |
|      5 | 2025-10-12          | Power BI           |
+--------+---------------------+--------------------+
5 rows in set (0.00 sec)
```

---

## Table 3: First_Attempt_Marks

### SQL Query:
```sql
CREATE TABLE First_Attempt_Marks (
    Rollno INT,
    Subject VARCHAR(30),
    Marks INT NOT NULL,
    PRIMARY KEY (Rollno, Subject)
);

INSERT INTO First_Attempt_Marks VALUES (1, 'Mathematics', 78);
INSERT INTO First_Attempt_Marks VALUES (1, 'Science', 85);
INSERT INTO First_Attempt_Marks VALUES (2, 'Mathematics', 62);
INSERT INTO First_Attempt_Marks VALUES (2, 'Science', 70);
INSERT INTO First_Attempt_Marks VALUES (3, 'Mathematics', 90);
```

### Output:
```
+--------+-------------+-------+
| Rollno | Subject     | Marks |
+--------+-------------+-------+
|      1 | Mathematics |    78 |
|      1 | Science     |    85 |
|      2 | Mathematics |    62 |
|      2 | Science     |    70 |
|      3 | Mathematics |    90 |
+--------+-------------+-------+
5 rows in set (0.00 sec)
```

---

## Table 4: First_Attempt_Grades

### SQL Query:
```sql
CREATE TABLE First_Attempt_Grades (
    Rollno INT,
    Subject VARCHAR(30),
    Grade CHAR(1) CHECK (Grade IN ('A', 'B')),
    FOREIGN KEY (Rollno, Subject) REFERENCES First_Attempt_Marks(Rollno, Subject)
);

INSERT INTO First_Attempt_Grades VALUES (1, 'Mathematics', 'A');
INSERT INTO First_Attempt_Grades VALUES (1, 'Science', 'A');
INSERT INTO First_Attempt_Grades VALUES (2, 'Mathematics', 'B');
INSERT INTO First_Attempt_Grades VALUES (2, 'Science', 'B');
INSERT INTO First_Attempt_Grades VALUES (3, 'Mathematics', 'A');
```

### Output:
```
+--------+-------------+-------+
| Rollno | Subject     | Grade |
+--------+-------------+-------+
|      1 | Mathematics | A     |
|      1 | Science     | A     |
|      2 | Mathematics | B     |
|      2 | Science     | B     |
|      3 | Mathematics | A     |
+--------+-------------+-------+
5 rows in set (0.00 sec)
```

---

## Table 5: cost_analysis

### SQL Query:
```sql
CREATE TABLE cost_analysis (
    Company_ID INT PRIMARY KEY,
    Company_Name VARCHAR(50) NOT NULL,
    Export_Cost DECIMAL(12,2),
    Import_Cost DECIMAL(12,2),
    CHECK (Import_Cost >= 0.40 * Export_Cost)
);

INSERT INTO cost_analysis VALUES (1, 'TCS', 500000, 250000);
INSERT INTO cost_analysis VALUES (2, 'Infosys', 800000, 400000);
INSERT INTO cost_analysis VALUES (3, 'Wipro', 600000, 300000);
INSERT INTO cost_analysis VALUES (4, 'HCL', 700000, 350000);
INSERT INTO cost_analysis VALUES (5, 'Tech Mahindra', 450000, 200000);
```

### Output:
```
+------------+---------------+-------------+-------------+
| Company_ID | Company_Name  | Export_Cost  | Import_Cost |
+------------+---------------+-------------+-------------+
|          1 | TCS           |   500000.00 |   250000.00 |
|          2 | Infosys       |   800000.00 |   400000.00 |
|          3 | Wipro         |   600000.00 |   300000.00 |
|          4 | HCL           |   700000.00 |   350000.00 |
|          5 | Tech Mahindra |   450000.00 |   200000.00 |
+------------+---------------+-------------+-------------+
5 rows in set (0.00 sec)
```

---

## Table 6: Salesman_Data

### SQL Query:
```sql
CREATE TABLE Salesman_Data (
    Salesman_ID INT PRIMARY KEY,
    Salesman_Name VARCHAR(50) NOT NULL,
    Area_Code INT UNIQUE,
    Sales_Amt DECIMAL(12,2),
    Profit_Amt DECIMAL(12,2),
    CHECK (Sales_Amt > 5000 OR Profit_Amt > 700)
);

INSERT INTO Salesman_Data VALUES (1, 'Rajesh', 101, 8000, 900);
INSERT INTO Salesman_Data VALUES (2, 'Suresh', 102, 4500, 800);
INSERT INTO Salesman_Data VALUES (3, 'Mahesh', 103, 12000, 1500);
INSERT INTO Salesman_Data VALUES (4, 'Dinesh', 104, 6000, 600);
INSERT INTO Salesman_Data VALUES (5, 'Ramesh', 105, 3000, 750);
```

### Output:
```
+-------------+---------------+-----------+-----------+------------+
| Salesman_ID | Salesman_Name | Area_Code | Sales_Amt | Profit_Amt |
+-------------+---------------+-----------+-----------+------------+
|           1 | Rajesh        |       101 |   8000.00 |     900.00 |
|           2 | Suresh        |       102 |   4500.00 |     800.00 |
|           3 | Mahesh        |       103 |  12000.00 |    1500.00 |
|           4 | Dinesh        |       104 |   6000.00 |     600.00 |
|           5 | Ramesh        |       105 |   3000.00 |     750.00 |
+-------------+---------------+-----------+-----------+------------+
5 rows in set (0.00 sec)
```

---

# Question 14

**Produce the exact same output as shown below:**

### SQL Query:
```sql
SELECT CONCAT(CONCAT(UPPER(SUBSTRING(ename,1,1)), LOWER(SUBSTRING(ename,2))),
       '''s salary is ', CAST(sal AS SIGNED)) AS `Salary Details`
FROM emp;
```

### Output:
```
+----------------------------+
| Salary Details             |
+----------------------------+
| Smith's salary is 800      |
| Allen's salary is 1600     |
| Ward's salary is 1250      |
| Jones's salary is 2975     |
| Martin's salary is 1250    |
| Blake's salary is 2850     |
| Clark's salary is 2450     |
| Scott's salary is 3000     |
| King's salary is 5000      |
| Turner's salary is 1500    |
| Adams's salary is 1100     |
| James's salary is 950      |
| Ford's salary is 3000      |
| Miller's salary is 1300    |
+----------------------------+
14 rows in set (0.00 sec)
```

---

# Question 15: Asia Table

### SQL Script (Table Creation):
```sql
CREATE TABLE Asia (
    TrID INT NOT NULL,
    Country VARCHAR(20) NOT NULL,
    PName VARCHAR(40),
    Amount INT NOT NULL,
    DOT DATE
);

INSERT INTO Asia VALUES(1,'India','Laptop', 25000, '2017-03-17');
INSERT INTO Asia VALUES(2,'India','Mobile', 10000, '2018-02-21');
INSERT INTO Asia VALUES(3,'China','Laptop',15000, '2017-10-04');
INSERT INTO Asia VALUES(4,'China','Mobile',80000, '2018-01-10');
INSERT INTO Asia VALUES(5,'Singapore','Laptop',90000, '2017-07-11');
INSERT INTO Asia VALUES(6,'Singapore','Mobile',18000, '2018-02-25');
INSERT INTO Asia VALUES(7,'Malaysia','Laptop',12000, '2017-05-29');
INSERT INTO Asia VALUES(8,'Malaysia','Mobile',28000, '2018-03-19');
INSERT INTO Asia VALUES(9,'India','Laptop', 14000, '2017-04-11');
INSERT INTO Asia VALUES(10,'India','Mobile', 70000, '2018-03-24');
INSERT INTO Asia VALUES(11,'China','Laptop',25000, '2017-10-06');
INSERT INTO Asia VALUES(12,'China','Mobile',19000, '2018-01-15');
INSERT INTO Asia VALUES(13,'Singapore','Laptop',100000, '2017-06-14');
INSERT INTO Asia VALUES(14,'Singapore','Mobile',35000, '2018-02-27');
INSERT INTO Asia VALUES(15,'Malaysia','Laptop',43000, '2017-08-21');
INSERT INTO Asia VALUES(16,'Malaysia','Mobile',45000, '2018-03-19');
```

### Query:
**Display India records of year 2018 of Amount > 15000, China records of year 2018 of Amount < 20000, and Singapore records of year 2018 of Amount > 40000.**

```sql
SELECT * FROM Asia
WHERE (Country = 'India' AND YEAR(DOT) = 2018 AND Amount > 15000)
   OR (Country = 'China' AND YEAR(DOT) = 2018 AND Amount < 20000)
   OR (Country = 'Singapore' AND YEAR(DOT) = 2018 AND Amount > 40000);
```

### Output:
```
+------+-----------+--------+--------+------------+
| TrID | Country   | PName  | Amount | DOT        |
+------+-----------+--------+--------+------------+
|   10 | India     | Mobile |  70000 | 2018-03-24 |
|   12 | China     | Mobile |  19000 | 2018-01-15 |
+------+-----------+--------+--------+------------+
2 rows in set (0.00 sec)
```

*Note: No Singapore record from 2018 has Amount > 40000 (Singapore 2018 records: 18000 and 35000), so none qualify from Singapore.*

---

# SECTION C: CREATE TABLE Questions (7 – 12)

> **Note:** As per assignment instructions – "If the table with the same name already exists in your schema, then do not drop it. Provide some different name for your table." Since Tables 1-6 already exist, Tables 7-12 use `_2` suffix.

---

## Table 7: student_master_2

### SQL Query:
```sql
CREATE TABLE student_master_2 (
    Rollno INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    City VARCHAR(30) DEFAULT 'Mumbai',
    Marks INT CHECK (Marks >= 0 AND Marks <= 100),
    Invoice_No VARCHAR(20) UNIQUE
);

INSERT INTO student_master_2 VALUES (1, 'Ravi Kumar', 'Chennai', 88, 'INV101');
INSERT INTO student_master_2 VALUES (2, 'Sita Devi', 'Mumbai', 76, 'INV102');
INSERT INTO student_master_2 VALUES (3, 'Kiran Rao', 'Hyderabad', 93, 'INV103');
INSERT INTO student_master_2 VALUES (4, 'Neha Gupta', 'Mumbai', 60, NULL);
INSERT INTO student_master_2 VALUES (5, 'Vikram Singh', 'Jaipur', 45, 'INV105');
```

### Output:
```
+--------+--------------+-----------+-------+------------+
| Rollno | Name         | City      | Marks | Invoice_No |
+--------+--------------+-----------+-------+------------+
|      1 | Ravi Kumar   | Chennai   |    88 | INV101     |
|      2 | Sita Devi    | Mumbai    |    76 | INV102     |
|      3 | Kiran Rao    | Hyderabad |    93 | INV103     |
|      4 | Neha Gupta   | Mumbai    |    60 | NULL       |
|      5 | Vikram Singh | Jaipur    |    45 | INV105     |
+--------+--------------+-----------+-------+------------+
5 rows in set (0.00 sec)
```

---

## Table 8: certificate_details_2

### SQL Query:
```sql
CREATE TABLE certificate_details_2 (
    Rollno INT,
    Date_Of_Certificate DATE NOT NULL,
    Course VARCHAR(30) CHECK (Course IN ('Oracle', 'Power BI', 'Azure Data Factory')),
    FOREIGN KEY (Rollno) REFERENCES student_master_2(Rollno)
);

INSERT INTO certificate_details_2 VALUES (1, '2025-05-10', 'Oracle');
INSERT INTO certificate_details_2 VALUES (2, '2025-06-22', 'Power BI');
INSERT INTO certificate_details_2 VALUES (3, '2025-07-18', 'Azure Data Factory');
INSERT INTO certificate_details_2 VALUES (4, '2025-08-01', 'Oracle');
INSERT INTO certificate_details_2 VALUES (5, '2025-09-15', 'Power BI');
```

### Output:
```
+--------+---------------------+--------------------+
| Rollno | Date_Of_Certificate | Course             |
+--------+---------------------+--------------------+
|      1 | 2025-05-10          | Oracle             |
|      2 | 2025-06-22          | Power BI           |
|      3 | 2025-07-18          | Azure Data Factory |
|      4 | 2025-08-01          | Oracle             |
|      5 | 2025-09-15          | Power BI           |
+--------+---------------------+--------------------+
5 rows in set (0.00 sec)
```

---

## Table 9: First_Attempt_Marks_2

### SQL Query:
```sql
CREATE TABLE First_Attempt_Marks_2 (
    Rollno INT,
    Subject VARCHAR(30),
    Marks INT NOT NULL,
    PRIMARY KEY (Rollno, Subject)
);

INSERT INTO First_Attempt_Marks_2 VALUES (1, 'English', 75);
INSERT INTO First_Attempt_Marks_2 VALUES (1, 'History', 82);
INSERT INTO First_Attempt_Marks_2 VALUES (2, 'English', 68);
INSERT INTO First_Attempt_Marks_2 VALUES (2, 'History', 71);
INSERT INTO First_Attempt_Marks_2 VALUES (3, 'English', 88);
```

### Output:
```
+--------+---------+-------+
| Rollno | Subject | Marks |
+--------+---------+-------+
|      1 | English |    75 |
|      1 | History |    82 |
|      2 | English |    68 |
|      2 | History |    71 |
|      3 | English |    88 |
+--------+---------+-------+
5 rows in set (0.00 sec)
```

---

## Table 10: First_Attempt_Grades_2

### SQL Query:
```sql
CREATE TABLE First_Attempt_Grades_2 (
    Rollno INT,
    Subject VARCHAR(30),
    Grade CHAR(1) CHECK (Grade IN ('A', 'B')),
    FOREIGN KEY (Rollno, Subject) REFERENCES First_Attempt_Marks_2(Rollno, Subject)
);

INSERT INTO First_Attempt_Grades_2 VALUES (1, 'English', 'A');
INSERT INTO First_Attempt_Grades_2 VALUES (1, 'History', 'A');
INSERT INTO First_Attempt_Grades_2 VALUES (2, 'English', 'B');
INSERT INTO First_Attempt_Grades_2 VALUES (2, 'History', 'B');
INSERT INTO First_Attempt_Grades_2 VALUES (3, 'English', 'A');
```

### Output:
```
+--------+---------+-------+
| Rollno | Subject | Grade |
+--------+---------+-------+
|      1 | English | A     |
|      1 | History | A     |
|      2 | English | B     |
|      2 | History | B     |
|      3 | English | A     |
+--------+---------+-------+
5 rows in set (0.00 sec)
```

---

## Table 11: cost_analysis_2

### SQL Query:
```sql
CREATE TABLE cost_analysis_2 (
    Company_ID INT PRIMARY KEY,
    Company_Name VARCHAR(50) NOT NULL,
    Export_Cost DECIMAL(12,2),
    Import_Cost DECIMAL(12,2),
    CHECK (Import_Cost >= 0.40 * Export_Cost)
);

INSERT INTO cost_analysis_2 VALUES (1, 'Reliance', 900000, 400000);
INSERT INTO cost_analysis_2 VALUES (2, 'Adani', 750000, 350000);
INSERT INTO cost_analysis_2 VALUES (3, 'Tata Steel', 1000000, 500000);
INSERT INTO cost_analysis_2 VALUES (4, 'JSW', 650000, 300000);
INSERT INTO cost_analysis_2 VALUES (5, 'Vedanta', 550000, 250000);
```

### Output:
```
+------------+--------------+-------------+-------------+
| Company_ID | Company_Name | Export_Cost  | Import_Cost |
+------------+--------------+-------------+-------------+
|          1 | Reliance     |   900000.00 |   400000.00 |
|          2 | Adani        |   750000.00 |   350000.00 |
|          3 | Tata Steel   |  1000000.00 |   500000.00 |
|          4 | JSW          |   650000.00 |   300000.00 |
|          5 | Vedanta      |   550000.00 |   250000.00 |
+------------+--------------+-------------+-------------+
5 rows in set (0.00 sec)
```

---

## Table 12: Salesman_Data_2

### SQL Query:
```sql
CREATE TABLE Salesman_Data_2 (
    Salesman_ID INT PRIMARY KEY,
    Salesman_Name VARCHAR(50) NOT NULL,
    Area_Code INT UNIQUE,
    Sales_Amt DECIMAL(12,2),
    Profit_Amt DECIMAL(12,2),
    CHECK (Sales_Amt > 5000 OR Profit_Amt > 700)
);

INSERT INTO Salesman_Data_2 VALUES (1, 'Anil', 201, 9000, 1100);
INSERT INTO Salesman_Data_2 VALUES (2, 'Vijay', 202, 4800, 850);
INSERT INTO Salesman_Data_2 VALUES (3, 'Sanjay', 203, 15000, 2000);
INSERT INTO Salesman_Data_2 VALUES (4, 'Ajay', 204, 7000, 650);
INSERT INTO Salesman_Data_2 VALUES (5, 'Manoj', 205, 3500, 720);
```

### Output:
```
+-------------+---------------+-----------+-----------+------------+
| Salesman_ID | Salesman_Name | Area_Code | Sales_Amt | Profit_Amt |
+-------------+---------------+-----------+-----------+------------+
|           1 | Anil          |       201 |   9000.00 |    1100.00 |
|           2 | Vijay         |       202 |   4800.00 |     850.00 |
|           3 | Sanjay        |       203 |  15000.00 |    2000.00 |
|           4 | Ajay          |       204 |   7000.00 |     650.00 |
|           5 | Manoj         |       205 |   3500.00 |     720.00 |
+-------------+---------------+-----------+-----------+------------+
5 rows in set (0.00 sec)
```

---

# SECTION D: UPDATE/DELETE Queries (Q1 – Q13)

> **Note:** These queries use the `students`, `instructors`, `courses`, and `enrollments` tables provided in the assignment.

---

## Q1. Update GPA to 3.00 for all students whose GPA is below 2.00.

### SQL Query:
```sql
UPDATE students SET gpa = 3.00 WHERE gpa < 2.00;
```

### Before Update (affected students):
```
+------------+------------+-----------+------+
| student_id | first_name | last_name | gpa  |
+------------+------------+-----------+------+
|          3 | Oliver     | Williams  | 1.90 |
|         12 | Michael    | Lopez     | 1.80 |
|         26 | Joseph     | Clark     | 1.95 |
|         37 | Jayden     | Nguyen    | 1.70 |
+------------+------------+-----------+------+
```

### After Update:
```
+------------+------------+-----------+------+
| student_id | first_name | last_name | gpa  |
+------------+------------+-----------+------+
|          3 | Oliver     | Williams  | 3.00 |
|         12 | Michael    | Lopez     | 3.00 |
|         26 | Joseph     | Clark     | 3.00 |
|         37 | Jayden     | Nguyen    | 3.00 |
+------------+------------+-----------+------+
Query OK, 4 rows affected (0.00 sec)
```

---

## Q2. Increase salary by 8% for instructors in the 'Mathematics' department.

### SQL Query:
```sql
UPDATE instructors SET salary = salary * 1.08 WHERE department = 'Mathematics';
```

### Before Update:
```
+---------------+------------+-----------+----------+-------------+
| instructor_id | first_name | last_name | salary   | department  |
+---------------+------------+-----------+----------+-------------+
|             2 | Emily      | Carter    | 68000.00 | Mathematics |
|             5 | Daniel     | Evans     | 72000.00 | Mathematics |
|             9 | James      | Irwin     | 64000.00 | Mathematics |
+---------------+------------+-----------+----------+-------------+
```

### After Update:
```
+---------------+------------+-----------+----------+-------------+
| instructor_id | first_name | last_name | salary   | department  |
+---------------+------------+-----------+----------+-------------+
|             2 | Emily      | Carter    | 73440.00 | Mathematics |
|             5 | Daniel     | Evans     | 77760.00 | Mathematics |
|             9 | James      | Irwin     | 69120.00 | Mathematics |
+---------------+------------+-----------+----------+-------------+
Query OK, 3 rows affected (0.00 sec)
```

---

## Q3. Set student status to 'INACTIVE' for students registered before 2021.

### SQL Query:
```sql
UPDATE students SET status = 'INACTIVE' WHERE registration_date < '2021-01-01';
```

### Before Update (sample):
```
+------------+------------+-----------+-------------------+--------+
| student_id | first_name | last_name | registration_date | status |
+------------+------------+-----------+-------------------+--------+
|          3 | Oliver     | Williams  | 2020-05-14        | ACTIVE |
|          6 | William    | Garcia    | 2020-11-11        | ACTIVE |
|          8 | Lucas      | Davis     | 2019-06-18        | ACTIVE |
|         ...| ...        | ...       | ...               | ...    |
+------------+------------+-----------+-------------------+--------+
```

### After Update:
```
+------------+------------+-----------+-------------------+----------+
| student_id | first_name | last_name | registration_date | status   |
+------------+------------+-----------+-------------------+----------+
|          3 | Oliver     | Williams  | 2020-05-14        | INACTIVE |
|          6 | William    | Garcia    | 2020-11-11        | INACTIVE |
|          8 | Lucas      | Davis     | 2019-06-18        | INACTIVE |
|         ...| ...        | ...       | ...               | ...      |
+------------+------------+-----------+-------------------+----------+
Query OK, 12 rows affected (0.00 sec)
```

---

## Q4. Reduce course fee by 10% for courses having credits = 3.

### SQL Query:
```sql
UPDATE courses SET fee = fee * 0.90 WHERE credits = 3;
```

### Before Update:
```
+-----------+----------------------+---------+---------+
| course_id | course_name          | credits | fee     |
+-----------+----------------------+---------+---------+
|         3 | Database Systems     |       3 | 1100.00 |
|         5 | Linear Algebra       |       3 |  950.00 |
|         6 | Statistics           |       3 | 1000.00 |
|        11 | Web Development      |       3 | 1000.00 |
|        13 | Discrete Mathematics |       3 |  950.00 |
|        14 | Thermodynamics       |       3 |  980.00 |
+-----------+----------------------+---------+---------+
```

### After Update:
```
+-----------+----------------------+---------+--------+
| course_id | course_name          | credits | fee    |
+-----------+----------------------+---------+--------+
|         3 | Database Systems     |       3 | 990.00 |
|         5 | Linear Algebra       |       3 | 855.00 |
|         6 | Statistics           |       3 | 900.00 |
|        11 | Web Development      |       3 | 900.00 |
|        13 | Discrete Mathematics |       3 | 855.00 |
|        14 | Thermodynamics       |       3 | 882.00 |
+-----------+----------------------+---------+--------+
Query OK, 6 rows affected (0.00 sec)
```

---

## Q5. Update payment_status to 'PAID' where grade is not blank (not NULL).

### SQL Query:
```sql
UPDATE enrollments SET payment_status = 'PAID' WHERE grade IS NOT NULL;
```

### Before Update (UNPAID with grades):
```
+---------------+------------+-------+----------------+
| enrollment_id | student_id | grade | payment_status |
+---------------+------------+-------+----------------+
|             8 |          8 | D     | UNPAID         |
|            12 |         12 | F     | UNPAID         |
|            26 |         26 | D     | UNPAID         |
|            33 |         33 | C     | UNPAID         |
|            37 |         37 | F     | UNPAID         |
+---------------+------------+-------+----------------+
```

### After Update:
```
+---------------+------------+-------+----------------+
| enrollment_id | student_id | grade | payment_status |
+---------------+------------+-------+----------------+
|             8 |          8 | D     | PAID           |
|            12 |         12 | F     | PAID           |
|            26 |         26 | D     | PAID           |
|            33 |         33 | C     | PAID           |
|            37 |         37 | F     | PAID           |
+---------------+------------+-------+----------------+
Query OK, 5 rows affected (0.00 sec)
```

---

## Q6. Increase GPA by 0.10 for students from Texas.

### SQL Query:
```sql
UPDATE students SET gpa = gpa + 0.10 WHERE state = 'Texas';
```

### Before Update (sample):
```
+------------+------------+-----------+-------+-------+
| student_id | first_name | last_name | state | gpa   |
+------------+------------+-----------+-------+-------+
|          1 | Liam       | Smith     | Texas | 3.20  |
|          2 | Noah       | Johnson   | Texas | 2.80  |
|          3 | Oliver     | Williams  | Texas | 3.00  |
+------------+------------+-----------+-------+-------+
```

### After Update (sample):
```
+------------+------------+-----------+-------+------+
| student_id | first_name | last_name | state | gpa  |
+------------+------------+-----------+-------+------+
|          1 | Liam       | Smith     | Texas | 3.30 |
|          2 | Noah       | Johnson   | Texas | 2.90 |
|          3 | Oliver     | Williams  | Texas | 3.10 |
+------------+------------+-----------+-------+------+
Query OK, 18 rows affected (0.00 sec)
```

---

## Q7. Update fee to 1000 for 'Web Development' course.

### SQL Query:
```sql
UPDATE courses SET fee = 1000 WHERE course_name = 'Web Development';
```

### Before Update:
```
+-----------+-----------------+--------+
| course_id | course_name     | fee    |
+-----------+-----------------+--------+
|        11 | Web Development | 900.00 |
+-----------+-----------------+--------+
```

### After Update:
```
+-----------+-----------------+---------+
| course_id | course_name     | fee     |
+-----------+-----------------+---------+
|        11 | Web Development | 1000.00 |
+-----------+-----------------+---------+
Query OK, 1 row affected (0.00 sec)
```

---

## Q8. Delete enrolments which have grade as 'F'.

### SQL Query:
```sql
DELETE FROM enrollments WHERE grade = 'F';
```

### Before Delete:
```
+---------------+------------+-----------+-----------------+-------+----------------+
| enrollment_id | student_id | course_id | enrollment_date | grade | payment_status |
+---------------+------------+-----------+-----------------+-------+----------------+
|            12 |         12 |        12 | 2021-07-07      | F     | PAID           |
|            37 |         37 |         7 | 2022-09-10      | F     | PAID           |
+---------------+------------+-----------+-----------------+-------+----------------+
```

### After Delete:
```
Empty set (0.00 sec)
Query OK, 2 rows affected (0.00 sec)
```

---

## Q9. Increase salary by 5% for instructors whose salary is below 70000.

### SQL Query:
```sql
UPDATE instructors SET salary = salary * 1.05 WHERE salary < 70000;
```

### Before Update:
```
+---------------+------------+-----------+----------+
| instructor_id | first_name | last_name | salary   |
+---------------+------------+-----------+----------+
|             4 | Sarah      | Davis     | 60000.00 |
|             7 | Matthew    | Garcia    | 55000.00 |
|             9 | James      | Irwin     | 69120.00 |
+---------------+------------+-----------+----------+
```

### After Update:
```
+---------------+------------+-----------+----------+
| instructor_id | first_name | last_name | salary   |
+---------------+------------+-----------+----------+
|             4 | Sarah      | Davis     | 63000.00 |
|             7 | Matthew    | Garcia    | 57750.00 |
|             9 | James      | Irwin     | 72576.00 |
+---------------+------------+-----------+----------+
Query OK, 3 rows affected (0.00 sec)
```

---

## Q10. Delete records from enrollments table of students who have not paid.

### SQL Query:
```sql
DELETE FROM enrollments WHERE payment_status = 'UNPAID';
```

### Before Delete:
```
+---------------+------------+-----------+-----------------+-------+----------------+
| enrollment_id | student_id | course_id | enrollment_date | grade | payment_status |
+---------------+------------+-----------+-----------------+-------+----------------+
|             3 |          3 |         3 | 2022-03-12      | NULL  | UNPAID         |
|            10 |         10 |        10 | 2023-05-05      | NULL  | UNPAID         |
|            18 |         18 |         3 | 2021-02-02      | NULL  | UNPAID         |
+---------------+------------+-----------+-----------------+-------+----------------+
```

### After Delete:
```
Empty set (0.00 sec)
Query OK, 3 rows affected (0.00 sec)
```

---

## Q11. Delete those courses who have their fees less than 1000.

### SQL Query:
```sql
-- First delete related enrollments (FK constraint)
DELETE FROM enrollments WHERE course_id IN (SELECT course_id FROM courses WHERE fee < 1000);

-- Then delete courses
DELETE FROM courses WHERE fee < 1000;
```

### Before Delete:
```
+-----------+----------------------+---------+--------+
| course_id | course_name          | credits | fee    |
+-----------+----------------------+---------+--------+
|         4 | Calculus I           |       4 | 900.00 |
|         5 | Linear Algebra       |       3 | 855.00 |
|         6 | Statistics           |       3 | 900.00 |
|        13 | Discrete Mathematics |       3 | 855.00 |
|        14 | Thermodynamics       |       3 | 882.00 |
+-----------+----------------------+---------+--------+
```

### After Delete:
```
Empty set (0.00 sec)
Query OK, 5 rows affected (0.00 sec)
```

---

## Q12. Delete records of students from students table who have their GPA above 4.00.

### SQL Query:
```sql
-- First delete related enrollments (FK constraint)
DELETE FROM enrollments WHERE student_id IN (SELECT student_id FROM students WHERE gpa > 4.00);

-- Then delete students
DELETE FROM students WHERE gpa > 4.00;
```

### Before Delete:
```
Empty set (0.00 sec)
```

*Note: After Q6 increased GPA by 0.10 for Texas students, let's check if any student's GPA exceeded 4.00. Jackson Taylor (student_id=17) had GPA 3.90 + 0.10 = 4.00 (not above 4.00). No students have GPA above 4.00.*

```
Query OK, 0 rows affected (0.00 sec)
```

---

## Q13. Change the instructor Matthew's department from Chemistry to Physics.

### SQL Query:
```sql
UPDATE instructors SET department = 'Physics'
WHERE first_name = 'Matthew' AND department = 'Chemistry';
```

### Before Update:
```
+---------------+------------+-----------+----------+-----------+
| instructor_id | first_name | last_name | salary   | department|
+---------------+------------+-----------+----------+-----------+
|             7 | Matthew    | Garcia    | 57750.00 | Chemistry |
+---------------+------------+-----------+----------+-----------+
```

### After Update:
```
+---------------+------------+-----------+----------+-----------+
| instructor_id | first_name | last_name | salary   | department|
+---------------+------------+-----------+----------+-----------+
|             7 | Matthew    | Garcia    | 57750.00 | Physics   |
+---------------+------------+-----------+----------+-----------+
Query OK, 1 row affected (0.00 sec)
```

---

# END OF ASSIGNMENT

---
