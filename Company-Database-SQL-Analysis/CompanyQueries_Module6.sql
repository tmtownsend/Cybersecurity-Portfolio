# retrieve names of employees in department 5 that works more than 10 hours
SELECT E.Fname, E.Lname
FROM EMPLOYEE E
JOIN WORKS_ON W ON E.Ssn = W.Essn
JOIN PROJECT P ON W.Pno = P.Pnumber
WHERE E.Dno = 5
  AND P.Pname = 'ProductX'
  AND W.Hours > 10;
  
  #names of all female employees who are supervised by Franklin Wong
SELECT E.Fname, E.Lname
FROM EMPLOYEE E
JOIN EMPLOYEE S ON E.Super_ssn = S.Ssn
WHERE S.Fname = 'Franklin'
  AND S.Lname = 'Wong'
  AND E.Sex = 'F';

#names of employees whose supervisor is a certain SSN
SELECT E.Fname, E.Lname
FROM EMPLOYEE E
JOIN EMPLOYEE S ON E.Super_ssn = S.Ssn
JOIN EMPLOYEE SS ON S.Super_ssn = SS.Ssn
WHERE SS.Ssn = '888665555';

#name of employees who do not work on a project 
SELECT E.Fname, E.Lname
FROM EMPLOYEE E
WHERE NOT EXISTS (
    SELECT 1 FROM WORKS_ON W
    WHERE W.Essn = E.Ssn
);

#view
CREATE VIEW ProjectSummary AS
SELECT P.Pname,
       D.Dname,
       COUNT(W.Essn) AS Num_Employees,
       SUM(W.Hours) AS Total_Hours
FROM PROJECT P
JOIN DEPARTMENT D ON P.Dnum = D.Dnumber
JOIN WORKS_ON W ON P.Pnumber = W.Pno
GROUP BY P.Pname, D.Dname
HAVING COUNT(W.Essn) > 1;

#retrieve the names of all employees who work on every project. 
SELECT E.Fname, E.Lname
FROM EMPLOYEE E
WHERE NOT EXISTS (
    SELECT P.Pnumber
    FROM PROJECT P
    WHERE NOT EXISTS (
        SELECT 1
        FROM WORKS_ON W
        WHERE W.Essn = E.Ssn AND W.Pno = P.Pnumber
    )
);

#names and addresses of all emmployees that work on at least 1 project in Houston
SELECT DISTINCT E.Fname, E.Lname, E.Address
FROM EMPLOYEE E
JOIN WORKS_ON W ON E.Ssn = W.Essn
JOIN PROJECT P ON W.Pno = P.Pnumber
WHERE P.Plocation = 'Houston'
  AND NOT EXISTS (
      SELECT 1
      FROM DEPT_LOCATIONS DL
      WHERE DL.Dnumber = E.Dno
        AND DL.Dlocation = 'Houston'
  );