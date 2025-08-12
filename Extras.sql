use homerental;

#1.
SELECT *
FROM Staff
WHERE branchNo IN (SELECT s.branchNo
FROM Staff s
Group BY branchNo
HAVING COUNT(staffNo) > 1);

#2.
CREATE VIEW custom AS
Select s.branchNo,s.staffNo,s.position,c.clientNo
From Staff s
JOIN Registration c ON s.staffNo = c.staffNo;

Select * FROM custom;

#3.
SELECT *
FROM Staff cross join Registration;

#4.
SELECT c.clientNo,c.fName,c.lName,b.branchNo, b.street,b.city
FROM Client c
JOIN Registration r ON c.clientNo = r.clientNo AND maxRent > 400
JOIN Branch b ON r.branchNo = b.branchNo;

#5.
select max(salary) as max_salary,branchNo 
from Staff group by branchNo ;


use homerental;

#1.
SELECT branchNo, position, salary FROM Staff s
	WHERE salary = (
         SELECT MAX(salary) FROM Staff
         WHERE branchNo = s.branchNo AND salary < (SELECT MAX(salary) FROM Staff 
         WHERE branchNo = s.branchNo))
     ORDER BY branchNo;
     
#2.
SELECT s.branchNo, s.position, s.salary, r.dateJoined
FROM Staff s
JOIN Registration r ON s.staffNo = r.staffNo
WHERE s.salary = (SELECT MAX(salary) FROM Staff WHERE branchNo = s.branchNo);
     
#3.
SELECT p.propertyNo, p.staffNo, p.branchNo, v.comment
FROM PropertyForRent p
JOIN Viewing v ON p.propertyNo = v.propertyNo;
     
#4.
SELECT branchNo, staffNo, fName, lName, position
FROM Staff
ORDER BY branchNo, staffNo;

#5.
alter table Staff  Add Location VARCHAR(20);
UPDATE Staff SET Location = 'Paris'
where staffNo = 'SL21' or Staffno = 'SA9';
UPDATE Staff SET Location = 'London'
where staffNo = 'SL41' or Staffno = 'SG14';
UPDATE Staff SET Location = 'Glasgow'
where staffNo = 'SG5' or Staffno = 'SG37';

select * from Staff;

#6.
SELECT 
        S.staffNo, 
        S.fName, 
        S.lName, 
        S.position, 
        S.Location, 
        S.branchNo
    FROM Staff S
    JOIN Branch B 
    ON S.branchNo = B.branchNo
    WHERE B.city=(
		select b2.city from Branch b2
        where b2.branchNo = S.branchNo);
    
#7. 
SELECT P.rooms, P.type, P.rent, P.propertyNo, P.city AS property_city, 
P.branchNo, B.city AS branch_city
FROM PropertyForRent P
JOIN Branch B ON P.branchNo = B.branchNo
WHERE P.postcode = B.postcode;

#8. 
SELECT PO.ownerNo, PO.fName, PO.lName, PO.address, PO.telNo, 
COUNT(P.propertyNo) AS property_count
FROM PrivateOwner PO JOIN PropertyForRent P 
ON PO.ownerNo = P.ownerNo
GROUP BY PO.ownerNo, PO.fName, PO.lName, PO.address, PO.telNo
ORDER BY property_count DESC LIMIT 1;

#9. 
select * from client
where fName like "m%";

#10.
select * from Privateowner
where length(fname) = 3;

SELECT s.staffNo,s.fName,s.lName,s.position,s.salary,s.branchNo
FROM Staff s
JOIN Branch b ON s.branchNo = b.branchNo
WHERE b.city = (
        SELECT b2.city FROM Branch b2
        WHERE b2.branchNo = s.branchNo);
        
SELECT P.propertyNo,P.staffNo,P.branchNo,V.comment
FROM PropertyForRent P
JOIN Viewing V ON P.propertyNo = V.propertyNo;
