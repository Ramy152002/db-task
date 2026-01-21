
select d.Dependent_name as 'Full Name', d.sex  
from Employee e , Dependent d
where  e.Sex='f'and d.Sex='f' and e.SSN=d.ESSN
union all
select d.Dependent_name, d.Sex 
from Dependent d ,Employee e
where e.Sex='m'and d.Sex='m' and e.SSN=d.ESSN;
