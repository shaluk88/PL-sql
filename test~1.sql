Select * from dept;
Select * from employee;
--left outer joint--
select e.EMP_name, e.salary, d.dept_name
from employee e, dept d 
where e.dept_id=d.dept_id(+);

---right outer joint---
select e.EMP_name, e.salary, d.dept_name
from employee e, dept d 
where e.dept_id (+)=d.dept_id;

----- right outer join--
select e.EMP_name, e.salary, d.dept_name
from employee e right outer join dept d on e.dept_id = d.dept_id;

-- left outer join---
select e.EMP_name, e.salary, d.dept_name
from employee e left outer join dept d on e.dept_id = d.dept_id;        

--------------

--bind variables--
set serveroutput on
declare 
V_salary number:= 5000;
begin
DBMS_output.PUt_line(V_Salary);
end;
----legacy--
variable V_salary number;
exec :V_salary:=5000;
print V_salary; 

--exception handling--
declare
V_name varchar2(30);
V_salary number;
begin
V_name:='shalini';
V_salary:=5000;
dbms_output.Put_line(V_name);
dbms_output.put_line(V_salary);
EXCEPTION
when others THEN 
dbms_output.put_line(sqlerrm);
end;

--exception handling 1--
declare
V_num1 number:=100;
V_num2 number:=1;
V_result number;
begin
V_result:=V_num1/V_num2;
dbms_output.put_line('Result:'||V_result);
exception
when others then
dbms_output.put_line('error occur'||sqlerrm);
end;

----exception handling 2--
declare
V_num1 number:=100;
V_num2 number:=0;
V_result number;
begin
V_result:=V_num1/V_num2;
dbms_output.put_line('Result:'||V_result);
exception
when others then
dbms_output.put_line('error occur'||sqlerrm);
dbms_output.put_line('error code :' || sqlcode);
end;

--exeception - no data found --
declare
V_emp_name employee.emp_name%type;
Begin
select emp_name into V_emp_name from employee 
where emp_id = 107;
dbms_output.Put_line(V_emp_name);
exception
--when no_data_found then
--dbms_output.Put_line('emp not found '||sqlcode);
when others then
dbms_output.Put_line(sqlerrm);
end;

--exception handling-- assignment --divisor 
--declare , exception - optional 

select * from employee;
insert into employee values (107,'rahul',20000,10);
commit;

---
declare
V_emp_name employee.emp_name%type;
Begin
select emp_name into V_emp_name from employee 
where dept_id=10;
dbms_output.Put_line(V_emp_name);
exception
when too_many_rows then
dbms_output.Put_line('multiple record found '||sqlcode);
when others then
dbms_output.Put_line(sqlerrm);
end;

---zero_divide--
declare
V_num1 number:=100;
V_num2 number:=0;
V_result number;
begin
V_result:=V_num1/V_num2;
dbms_output.put_line('Result:'||V_result);
exception
when Zero_divide then
dbms_output.put_line('divisor is equal to zero ' ||sqlcode);
when others then
dbms_output.put_line('error occur'||sqlerrm);
dbms_output.put_line('error code :' || sqlcode);
end;

select * from tab;





--implicity cursor, expilicty cursor--


select * from employee;

SET SERVEROUTPUT ON;

Declare
V_salary number;
Begin
select salary into V_salary from employee where emp_ID =102;
dbms_output.put_line(V_salary);
END;

--Explicity Cursor--
declare
cursor emp_cursor is
select emp_id,emp_name,salary from employee;
V_emp_id employee.emp_id%type;
V_emp_name employee.emp_name%type;
V_salary employee.salary%type;
begin
open emp_cursor;
loop
fetch emp_cursor
into
V_emp_id, V_emp_name, V_salary;
exit when emp_cursor%notfound;
Dbms_output.put_line(V_emp_id ||' '|| V_emp_name || ' '|| V_salary);
end loop;
close emp_cursor;
end;

select * from Dept;

declare
Cursor dep_cursor is
select dept_id,Dept_name from dept;
V_dept_id dept.dept_id%type;
V_dept_name dept.Dept_name%type;
begin
open Dep_cursor;
loop
fetch dep_cursor
into
V_dept_id,V_Dept_name;
exit when dep_cursor%notfound;
DbMS_output.put_line(V_dept_id ||' '|| V_Dept_name);
end loop;
close dep_cursor;
end;

--implicity cursor --
begin
update employee set salary = salary +1000 where dept_id=10;
dbms_output.put_line('row updated by shalini ' || sql%rowcount);
end;

declare
cursor emp1_cursor (V_dept_id number) is
select emp_id,emp_name,Salary from employee
where dept_id =V_dept_id;
begin
for
emp_rec in emp1_cursor(20)
loop
dbms_output.put_line(emp_rec.emp_name || ' ' || emp_rec.salary);
end loop;
end;

declare
cursor emp_cursor is
select emp_id,salary from employee;
type emp_type is table of
emp_cursor%rowtype;
V_emp_data emp_type;
begin
open emp_cursor;
loop
fetch emp_cursor
bulk collect into V_emp_data
limit 100;
exit when V_emp_data.count=0;
forall i in 1.. V_emp_data.count
update employee set salary = 
V_emp_data (i).salary+500
where emp_id =V_emp_data(i).emp_id;
end loop;
close emp_cursor;
end;







select * from Employee;


-- Create a table - 2 to 3 Columns  , primary _key - Emp_id , unqiue Key - Email _id-- Assignement--, null - ''


CREATE TABLE Employee1 (
    Emp_id INT PRIMARY KEY,
    Email_id VARCHAR(100) UNIQUE);
    
INSERT INTO Employee1 (Emp_id, Email_id) VALUES(101, 'john@gmail.com');
INSERT INTO Employee1 (Emp_id, Email_id) VALUES(102, 'smith@gmail.com');
INSERT INTO Employee1 (Emp_id, Email_id) VALUES(103, 'alex@gmail.com');

select * from employee;


set serveroutput on

begin
insert into employee1 values(104, 'john1@gmail.com');
dbms_output.put_line('record inserted successfully');
exception 
when dup_val_on_index then
dbms_output.put_line('error duplicate found' );
when others then 
dbms_output.put_line('errors'||sqlerrm);
end;


--handling null values --
declare
e_null_value exception;
pragma exception_init(e_null_value, -1400);
begin
insert into employee1(emp_id, Email_id) values (null,'dhana@gmail.com');
dbms_output.put_line('record inserted successfully');
exception
when dup_val_on_index then
dbms_output.put_line('error duplicate found' );
when others then 
dbms_output.put_line('errors '||sqlerrm);
end;

--ref cursor--
declare
type emp_ref_cursor is ref cursor;
V_cursor emp_ref_cursor;
V_emp_id employee.emp_id%type;
V_name employee.emp_name%type;
V_salary employee.salary%type;
begin
open V_cursor 
for
select emp_id, emp_name, salary from employee;
loop
fetch V_cursor into v_emp_id, V_name, V_salary;
exit when V_cursor%notfound;
dbms_output.put_line(V_emp_id||'  '||V_name || '  '|| V_salary);
end loop;
close V_cursor;
end;

-- Assignment -- Declare -- V_ , add Cursor,, select * data insert --
declare
cursor emp_cursor is
select emp_id,salary from employee;
type emp_type is table of
emp_cursor%rowtype;
V_emp_data emp_type;
begin
open emp_cursor;
loop
fetch emp_cursor
bulk collect into V_emp_data
limit 100;
exit when V_emp_data.count=0;
forall i in 1.. V_emp_data.count
update employee set salary = 
V_emp_data (i).salary*2.75
where emp_id =V_emp_data(i).emp_id;
end loop;
close emp_cursor;
end;


--cursor with limit optimisation--
declare
cursor C_emp is 
select emp_id, emp_name ,salary, dept_id from employee;
type emp_type is table of C_emp%rowtype;
V_emp_id emp_type;
begin
open C_emp;
loop
fetch C_emp bulk collect into V_emp_id limit 100;
exit when V_emp_id.count=0;
for i in 1.. V_emp_id.count
loop
dbms_output.put_line(V_emp_id(i).emp_id||'  '||V_emp_id(i).emp_name||'  '||V_emp_id(i).salary||'  '||V_emp_id(i).dept_id);
end loop; 
end loop;
close C_emp;
end;


Declare
cursor C_emp is 
select emp_id, emp_name , salary from employee;
begin
for emp in C_emp
loop
begin
if emp.salary is null then
raise_application_error(-1500, ' salary is null' || emp.emp_id);
end if;
dbms_output.put_line(emp.emp_name ||'  '|| emp.salary);
exception
when others then 
dbms_output.put_line('Error ' || sqlerrm);
end;
end loop;
end;

insert into employee values(108,'Suddu', null, 20);

commit;

--Procedure-- in parameter
set serveroutput on;
create or replace procedure get_employees (
V_emp_id in number) is
V_name employee.emp_name%type;
V_salary employee.salary%type;
begin
select emp_name, salary into V_name, V_salary from employee
where emp_id =V_emp_id;
dbms_output.put_line('Name: ' || V_name ||'  '||'salary: '|| V_salary);
exception
when no_data_found then 
dbms_output.put_line('employee not found');
when others then 
dbms_output.put_line(sqlerrm);
end;

exec get_employees(109);

-- out parameter--
create or replace procedure get_salary(
V_emp_id IN number,
V_salary OUT number) 
IS
BEGIN
select salary into V_salary from employee
where emp_id=V_emp_id;
exception
when no_data_found then
V_salary := NULL;
end;

exec get_salary(101);

declare 
V_salary number;
begin
get_salary(101,V_salary);
dbms_output.put_line('Employee Salary: '|| V_salary);
end; 

--inout parameter--

create or replace procedure Calculate_salary(
P_salary IN OUT number,
P_percent IN number) IS 
begin
P_salary := P_salary + (P_salary + P_percent/100);
end;

declare
V_salary number := 50000;
begin
calculate_salary(V_salary ,0.5);
dbms_output.put_line('new salary: ' ||V_salary);
end;

-- 
//** Difference Between IN, OUT and IN OUT
--Feature IN OUT IN OUT
--Pass value Yes No Yes
--Return value No Yes Yes
--Read inside procedure Yes After assignment Yes
--Modify parameter No Yes Yes
--Default mode Yes No No**//
--

create or replace procedure add_employee (
P_emp_id IN number, P_name IN varchar2, p_salary IN number,P_dept_id IN number,
P_status OUT varchar2) is
begin
insert into employee ( emp_id, emp_name, salary, dept_id) values(
P_emp_id, P_name, P_salary,P_dept_id);
p_status:= 'employee inserted successfully';
exception
when dup_val_on_index then
P_status:= 'employee id already existed';
when others then 
dbms_output.put_line(sqlerrm);
end;

declare
V_status varchar2 (200);
begin
add_employee (109, 'anil', 25000, 70, V_status);
dbms_output.put_line(V_status);
end;

select * from employee1

delete employee where emp_id=109

create table emp ( 
id number (10) primary key,
name varchar2 (50),
salary number(10,2),
email varchar2(100) unique,
dept_id number (5)
);

insert into emp values (101, 'john', 25000, '1john@gmail.com', 10);
insert into emp values (102, 'Shalini', 22000, 'shalini@gmail.com', 20);
insert into emp values (103, 'suddu', 23000, 'suddu@gmail.com', 30);

commit; 
select * from emp;

create or replace procedure add_emp1 (
P_emp_id IN number, P_name IN varchar2, p_salary IN number,P_email IN varchar2, P_dept_id IN number,
P_status OUT varchar2) is
begin
insert into emp (id, name, salary, email, dept_id) values(
P_emp_id, P_name, P_salary,P_email,P_dept_id);
p_status:= 'employee inserted successfully';
exception
when dup_val_on_index then
P_status:= 'employee id already existed';
when others then 
dbms_output.put_line(sqlerrm);
end;

declare
V_status varchar2 (200);
begin
add_emp1 (109, 'anil', 25000, 'anil@gmail.com', 70, V_status);
dbms_output.put_line(V_status);
end;

Select * from emp;
update emp set salary = 50000 where id =101;
update emp set salary = 70000 where id =102;
update emp set salary = 80000 where id =103;
update emp set salary = 120000 where id =109;

Commit;

create or replace procedure salary_incr(
P_id IN number) IS 
V_salary number;
V_incr number;
V_new_salary number;
begin
select salary into V_salary from emp where Id = P_id;
if V_salary <50000 then 
V_incr:= 20;
elsif 
V_salary <=100000 then
V_incr:= 10;
else
V_incr:= 5;
end if;
V_new_salary := V_salary +(V_salary*V_incr/100);
update emp set salary = V_new_salary where ID = P_id;
dbms_output.Put_line('Old Salary: '|| V_salary );
dbms_output.put_line('Increment : '|| V_incr ||'%');
dbms_output.put_line('New Salary : '|| V_new_salary );
exception
when no_data_found then 
dbms_output.put_line('Employee Not Found');
when others then
dbms_output.put_line(sqlerrm);
end;

set serveroutput on
exec salary_incr (101);
//**
create or replace procedure high_sal_emp 
(
    p_emp_id IN NUMBER
)
IS cursor C_emp IS select id, name, salary from emp where salary >50000  AND id = p_emp_id;
V_emp_id emp.id%TYPE;
V_name   emp.name%TYPE;
V_salary emp.salary%TYPE;
V_count number :=0;
begin
open C_emp;
loop
fetch
C_emp INTO V_emp_id, V_name, V_salary;
exit when C_emp%notfound;
V_count:=V_count+1;
dbms_output.put_line( V_emp_id || '  '|| V_name ||'  ' || V_salary);
end loop;
close C_emp;
dbms_output.put_line('Total Employees' || V_count);
exception
when no_data_found then 
dbms_output.put_line('Employee Not Found');
when others then
dbms_output.put_line(sqlerrm);
end;
**//
begin
 high_sal_emp(102);
end;
--
CREATE OR REPLACE PROCEDURE high_sal_emp
(
    p_emp_id IN NUMBER
)
IS
    CURSOR C_emp IS
        SELECT id, name, salary
        FROM emp
        WHERE salary > 50000
        AND id = p_emp_id;

    V_emp_id emp.id%TYPE;
    V_name   emp.name%TYPE;
    V_salary emp.salary%TYPE;

    V_count NUMBER := 0;

BEGIN
    OPEN C_emp;

    LOOP
        FETCH C_emp
        INTO V_emp_id, V_name, V_salary;

        EXIT WHEN C_emp%NOTFOUND;

        V_count := V_count + 1;

        DBMS_OUTPUT.PUT_LINE(
            V_emp_id || ' ' ||
            V_name || ' ' ||
            V_salary
        );

    END LOOP;

    CLOSE C_emp;

    IF V_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Employee Not Found');
    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'Total Employees: ' || V_count
        );
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        IF C_emp%ISOPEN THEN
            CLOSE C_emp;
        END IF;

        DBMS_OUTPUT.PUT_LINE(SQLERRM);
        RAISE;

END;
/
---

implicity --
select * from emp where salary > -- top 10--

select * from employee
order by EMP_ID desc

--procedure create replace, employee find out salary dept id 20 , Update table first for 20 dept id -- 
insert into employee values (110, 'john', 30000, 20);
insert into employee values (111, 'sanjana', 25000, 20);
commit;

create or replace procedure dept_sal

IS
Cursor c_sal IS
select emp_id, emp_name, Salary, dept_id
from employee
where dept_id =20;
    V_emp_id employee.emp_id%TYPE;
    V_name   employee.emp_name%TYPE;
    V_salary employee.salary%TYPE;
    V_dept_id employee.dept_id%type;
begin
open c_sal;
loop
fetch c_sal INTO
V_emp_id,
V_name,
V_salary,
V_dept_id;
EXIT WHEN c_sal%NOTFOUND;
dbms_output.put_line ('emp Id: ' || V_emp_id||' Name: ' || V_name ||' Salary: ' || V_salary ||' Dept ID: ' || V_dept_id);
end loop;
close c_sal;
end;
/

set serveroutput on
exec dept_sal

--function--
create or replace function get_bonus
return number
IS 
begin
return 5000;
end;

select  get_bonus ( ) from dual;

create or replace function get_square
(V_number in Number)
return number
IS
begin
return V_number*V_number;
end;

select get_square(9) from dual;

--annual emp salary --
create or replace function annual_salary 
(
P_monthly_salary in Number,
P_bonus in Number )
return number
IS
Begin
return 
(P_monthly_salary*12)+P_bonus;
end;

select annual_salary (20000,5000) from dual;

create or replace function check_bonus
(
P_salary in Number)
return Varchar2
IS
begin
if
P_salary >=50000 then
return ' Eligible';
else
return 'Not Eligible';
end if;
end;

select check_bonus (49000) from dual;

select * from employee;

-- salary employee --

create or replace function get_emp_salary
(
P_emp_id in Number)
return number
IS
V_salary number;
begin
select salary into V_salary from employee
where emp_id = P_emp_id;
return V_salary;
end;

exception 
when no_data_found then 
return 0;
when too_many_rows then
return -1;

select emp_id, emp_name, get_emp_salary (emp_id) from employee;


--
create or replace function salary_grade 
(
V_salary in Number)
return varchar2
IS
begin
return 
case
when V_salary >=64000 then
'A'
when V_salary>=40000 then
'B'
when V_salary>=30000 then
'C'
else
'D'
end;
end;

select * from employee;

select emp_name, salary,salary_grade(salary)as grade from Employee;

create or replace function get_emp_name
(
P_emp_id in number)
return varchar2
IS
V_name varchar2 (101);
begin
select emp_name into V_name from employee
where emp_id =P_emp_id;
return V_name;
exception
when no_data_found then
return 'employee not found';
when others then
raise_application_error(-2001,'error retiever employee' || sqlerrm);
end;

select get_emp_name(102) from dual;

create or replace function get_dept_salary
(
P_dept in varchar2)
return number
IS
cursor c_emp is
select salary from employee
where dept_id=P_dept;
V_total number:= 0;
begin
for rec in c_emp 
loop
V_total:=V_total+rec.salary;
end loop;
return V_total;
end;

select get_dept_salary (30) from dual;
select * from employee;

--108625--

create or replace function get_tax
(
P_salary in number)
return number
IS
begin
return P_salary*0.30;
end;

select get_tax(5000) from dual;

select emp_name, salary, get_tax(salary)as tax from employee;

create or replace function calc_bonus
(
V_salary in number,
V_dept in varchar2)
return number
IS
V_bonus number;
begin
if
V_dept=10 then 
V_bonus:=V_salary*0.15;
elsif
V_dept=20 then 
V_bonus:=V_salary*0.20;
else
V_bonus:=V_salary*0.05;
end if; 
return V_bonus;
end;

select emp_name, dept_id, salary ,calc_bonus(salary,dept_id)as bonus from employee;


create or replace function get_table_rowcount
(
p_table_name in varchar2)
return number
authid current_user 
IS
V_count number;
V_table_name varchar2(100);
V_sql varchar2(200);
begin
V_table_name:=
DBMS_assert.sql_object_name(
P_table_name);
V_sql:='select count (*) from ' || V_table_name;
execute immediate V_sql into V_count;
return V_count;
exception 
when others then 
raise_application_error (-2002, 'unable to retrive the table count'|| sqlerrm);
end;

select get_table_rowcount ('shalini.employee') from dual;


select get_table_rowcount ('suddu.emp') from dual;

--employee summary--
create or replace function get_dept_emp
(P_dept in varchar2
)
return 
sys_refcursor
IS
V_cursor sys_refcursor;
begin
open V_cursor for 
select emp_id, emp_name, salary, dept_id from employee
where dept_id=P_dept 
order by salary desc;
return V_cursor;
end;

set serveroutput on
declare V_cursor sys_refcursor;
V_emp_id number;
V_emp_name varchar2(100);
V_salary number(10);
V_dept_id varchar2(20);
begin
V_cursor:=get_dept_emp(10);
loop 
fetch
V_cursor into V_emp_id, V_emp_name, V_salary, V_dept_id;
exit when V_cursor%notfound;
dbms_output.put_line(V_emp_id || ' ' || V_emp_name || '  ' || V_salary);
end loop;
close V_cursor;
end;

--rank , dense rank --



CREATE TABLE employees (
    emp_id NUMBER PRIMARY KEY,
    emp_name VARCHAR2(50),
    department VARCHAR2(30),
    salary NUMBER
);
INSERT INTO employees VALUES (101, 'Rahul', 'IT', 90000);
INSERT INTO employees VALUES (102, 'Amit', 'IT', 80000);
INSERT INTO employees VALUES (103, 'Priya', 'IT', 80000);
INSERT INTO employees VALUES (104, 'Neha', 'IT', 70000);
INSERT INTO employees VALUES (105, 'Vikas', 'IT', 60000);
INSERT INTO employees VALUES (106, 'Karan', 'IT', 60000);

INSERT INTO employees VALUES (107, 'Sashi', 'IT', 60000);
INSERT INTO employees VALUES (108, 'sagar', 'IT', 40000);
COMMIT;

select * from employees;

select emp_id, Emp_name, salary , Rank () over (order by salary desc) as  salary_rank from employees;

select emp_id, Emp_name, salary , dense_Rank () over (order by salary desc) as  salary_rank from employees;

select emp_id, Emp_name, salary , row_number () over (order by salary desc) as  salary_rank from employees;




