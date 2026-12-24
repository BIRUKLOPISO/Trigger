-- To work with triggers you need to first open "MySQL Command Line Client" and fill password.
create table trigger_test(
message VARCHAR(40)
);


DELIMITER $$-- You have to first copy and paste this line on MySQL Command Line Client then enter. 
create trigger my_trigger before insert -- Next the following lines till end$$.
	on employee 
	for each row begin 
		insert into trigger_test values ('added new employee');
	end $$ 
DELIMITER ;-- Finally this line.



insert into employee VALUES('109', 'William', 'Ivanov', '1987-09-30', 'M', 300000, 106, 3);

select *from trigger_test;


-- Now general Delimiter. Follow the same procedure to copy and paste.
DELIMITER $$ 
create trigger my_trigger2 before insert 
	on employee 
	for each row begin 
		insert into trigger_test values (new.first_name);
	end $$ 
DELIMITER ;

insert into employee VALUES('110', 'Raymond', 'Brandon', '1997-09-23', 'M', 30000, 107, 3);

select *from trigger_test;


-- Now we use conditionals.
DELIMITER $$ 
create trigger my_trigger1 before insert -- Here you can change 'brfor' to 'afrer' and insert to 'Update' or 'delete'. 
	on employee 
	for each row begin
		if new.SEX = 'M' then 
		   insert into trigger_test values ('added male employee');
        elseif new.SEX = 'F'  then 
		   insert into trigger_test values ('added female employee');
		else
		   insert into trigger_test values ('No more options!');
		end if;
	end $$ 
DELIMITER ;

insert into employee VALUES('111', 'Raya', 'Bukayu', '2000-11-11', 'M', 30000, 107, 3);

select *from trigger_test;



/*Finally you can drop the triggers to in MySQL Command Line Client.
 with DROP TRIGGER trigger_test;
 */
 

















