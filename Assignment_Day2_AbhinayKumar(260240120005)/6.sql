SELECT ename,sal,job,deptno,
CASE
WHEN deptno=20 AND job='CLERK' THEN sal*1.30
WHEN deptno=20 AND job='ANALYST' THEN sal*1.50
WHEN deptno=30 AND job='MANAGER' THEN sal*1.60
WHEN deptno=30 AND job='SALESMAN' THEN sal*1.70
WHEN deptno=10 AND job='CLERK' THEN sal*1.10
ELSE sal+500
END AS new_salary
FROM emp;
