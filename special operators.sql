create database 10k;
use 10k;
CREATE TABLE DEPT (
    DEPTNO INT PRIMARY KEY,
    DNAME VARCHAR(14),
    LOC VARCHAR(13)
);
INSERT INTO DEPT VALUES
(10,'ACCOUNTING','NEW YORK'),
(20,'RESEARCH','DALLAS'),
(30,'SALES','CHICAGO'),
(40,'OPERATIONS','BOSTON');
CREATE TABLE EMP (
    EMPNO INT PRIMARY KEY,
    ENAME VARCHAR(10),
    JOB VARCHAR(20),
    MGR INT,
    HIREDATE DATE,
    SAL DECIMAL(7,2),
    COMM DECIMAL(7,2),
    DEPTNO INT,
    FOREIGN KEY (DEPTNO) REFERENCES DEPT(DEPTNO)
);

INSERT INTO EMP VALUES
(7369,'SMITH','CLERK',7902,'1980-12-17',800,NULL,20),
(7499,'ALLEN','SALESMAN',7698,'1981-02-20',1600,300,30),
(7521,'WARD','SALESMAN',7698,'1981-02-22',1250,500,30),
(7566,'JONES','MANAGER',7839,'1981-04-02',2975,NULL,20),
(7654,'MARTIN','SALESMAN',7698,'1981-09-28',1250,1400,30),
(7698,'BLAKE','MANAGER',7839,'1981-05-01',2850,NULL,30),
(7782,'CLARK','MANAGER',7839,'1981-06-09',2450,NULL,10),
(7788,'SCOTT','ANALYST',7566,'1982-12-09',3000,NULL,20),
(7839,'KING','PRESIDENT',NULL,'1981-11-17',5000,NULL,10),
(7844,'TURNER','SALESMAN',7698,'1981-09-08',1500,0,30),
(7876,'ADAMS','CLERK',7788,'1983-01-12',1100,NULL,20),
(7900,'JAMES','CLERK',7698,'1981-12-03',950,NULL,30),
(7902,'FORD','ANALYST',7566,'1981-12-03',3000,NULL,20),
(7934,'MILLER','CLERK',7782,'1982-01-23',1300,NULL,10);
select* from emp;
select*from emp where comm is null;
select*from emp where mgr is null;
select*from emp where job='salesman' and deptno=30;
select*from emp where job='salesman' and deptno=30 and sal>1500;
select*from emp where ename like 's%' or ename like 'a%';
select*from emp where deptno not in(10,20);
select*from emp where ename not like 's%';
select*from emp where mgr is not null and deptno=10;
select*from emp where comm is null and job='clerk';
select*from emp where mgr is null and deptno in(10,30);
select*from emp where job='salesman' and deptno=30 and sal>2450;
select*from emp where job='analyst' and deptno=20 and sal>2500;
select* from emp where ename like 'm%' or ename like 'j%';
select ename,sal,sal*12 as annual_sal from emp where deptno=30;
select*from emp where ename not like '%ES' AND ename not like '%r';
select ename ,sal,sal*12 as hiked_sal from emp where mgr is not null and deptno=10;
select*from emp where job='salesman' and ename like '%e_' and sal between 1000 and 9999;
select*from emp where hiredate>'1981-12-31';
select*from emp where extract(month from hiredate)=2;
select*from emp where job not in('manager','clerk') and deptno in(10,20) and  sal between 1000 and 3000;

