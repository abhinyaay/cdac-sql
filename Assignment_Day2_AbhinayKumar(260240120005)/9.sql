SELECT ename,
sal,
sal*0.30 AS tax,
sal - sal*0.30 AS take_home
FROM emp
WHERE deptno=20;