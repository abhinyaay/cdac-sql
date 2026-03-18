SELECT ename,
sal,
comm,
sal + IFNULL(comm, sal*0.10) AS total_salary
FROM emp;
