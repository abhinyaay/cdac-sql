SELECT ename,
sal,
comm,
sal + comm*0.30 AS total
FROM emp
WHERE ABS(sal - comm) <= 1200;