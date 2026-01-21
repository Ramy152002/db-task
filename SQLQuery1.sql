--task 1
select d.Dependent_name as 'Full Name', d.sex  
from Employee e , Dependent d
where  e.Sex='f'and d.Sex='f' and e.SSN=d.ESSN
union all
select d.Dependent_name, d.Sex 
from Dependent d ,Employee e
where e.Sex='m'and d.Sex='m' and e.SSN=d.ESSN;

--task 2
select CONCAT_WS(' ',e.Fname,e.Lname ), p.Pname, sum(w.Hours)
from Project p , Employee e , Works_for w 
where e.SSN=w.ESSn and w.Pno=p.Pnumber
group by CONCAT_WS(' ',e.Fname,e.Lname ), p.Pname
--order by CONCAT_WS(' ',e.Fname,e.Lname )

--task 3
select d.*
from Departments d , Employee e
where e.SSN=(select min(e.ssn) from employee e )and e.Dno=d.Dnum;

--task 4
select d.Dname, max(e.Salary) [max ],min(e.Salary) as 'min', avg(e.Salary) 'average'
from Employee e, Departments d 
where e.Dno= d.Dnum
group by d.Dname

--task 5

select distinct( CONCAT_WS(' ',e.Fname,e.Lname))
from Dependent, Employee e join Departments dep 
on dep.MGRSSN=e.SSN 
WHERE NOT EXISTS (
    SELECT ESSN
    FROM Dependent dep
    WHERE dep.ESSN = e.SSN
);

--select
-- task 6 6.	For each department-- if its average salary is less than the average salary of all employees
-- display its number, name and number of its employees. 
SELECT d.Dname, d.Dnum, COUNT(e.SSN) AS EmpCount
FROM Departments d
JOIN Employee e
    ON e.Dno = d.Dnum
GROUP BY d.Dname, d.Dnum
HAVING AVG(e.Salary) <
       (SELECT AVG(Salary) FROM Employee);

--group by d.Dname


-- task 7 7.	Retrieve a list of employee’s names and the projects names they are working on 
--ordered by department number and within each department, ordered alphabetically by last name, first name

select e.Fname ,p.Pname 
from Employee e inner join Works_for w 
on w.ESSn = e.SSN join Project p 
on w.Pno=p.Pnumber join Departments d 
on d.Dnum=e.Dno
order by d.Dnum ,e.Lname,e.Fname

-- task 8 8.	Try to get the max 2 salaries using sub query
select salary from Employee 
where salary in (
select top 2  salary
from employee order by salary desc 
)

-- task 9 9.	Get the full name of employees that is similar to any dependent name
select CONCAT_WS(' ',e.Fname,e.Lname) 
from Employee e , Dependent d
where CONCAT_WS(' ',e.Fname,e.Lname)=d.Dependent_name and e.SSN = d.ESSN

--10.	Display the employee number and name if at least one of them have dependents (use exists keyword) self-study.

select distinct e.SSN, e.Fname 
from Employee e, Dependent d 
where e.SSN =d.ESSN and  exists (select  ESSN from Employee where ssn=ESSN)

---
select distinct e.ssn, e.fname
from Employee e join Dependent d
on e.SSN = d.ESSN

--task 11 In the department table insert new department called "DEPT IT”, with id 100,
--employee with SSN = 112233 as a manager for this department.
--The start date for this manager is '1-11-2006'

select * from Departments
insert into Departments 
values ('DEPT IT',100,112233,'11-1-2006')
select * from Departments

--task 12 
/*
12.	Do what is required if you know that : Mrs.Noha Mohamed(SSN=968574)  moved to be the 
manager of the new department (id = 100), and they give you(your SSN =102672) her position 
(Dept. 20 manager) 
a.	First try to update her record in the department table
b.	Update your record to be department 20 manager.
c.	Update the data of employee number=102660 to be in your teamwork 
(he will be supervised by you) (your SSN =102672)
*/
--12
select * from Departments d where d.Dnum=100
select * from Departments d where d.MGRSSN=968574
begin transaction
	begin try
		update Departments 
		set MGRSSN=968574 where Dnum=100
		update Departments 
		set MGRSSN=102672 where Dnum=20
		update Employee 
		set Superssn=102672 where ssn=102660
		commit
	end try
	begin catch
		rollback
	end catch 

select * from Employee where ssn =968574
--task 13
update Departments set MGRSSN=102672 where MGRSSN=223344
update Employee set Superssn=102672 where Superssn=223344
update Employee set Superssn=NULL where ssn=223344

delete from Dependent   where ESSN=223344
delete from Employee 
where SSN=223344

--task 14 Try to update all salaries of employees who work in Project ‘Al Rabwah’ by 30%
update Employee 
set Salary*=1.3
where ssn in
	(select e.ssn from Employee e ,Project p , Works_for w
	where w.ESSn = e.SSN and w.Pno=p.Pnumber and p.Pname='Al Rabwah'
	)




