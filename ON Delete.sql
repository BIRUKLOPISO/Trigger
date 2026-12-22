create table Staffs(
staff_id INT primary key,
first_name VARCHAR (20),
last_name VARCHAR(20)
);

CREATE TABLE Shop (
  shop_id INT PRIMARY KEY,
  shop_name VARCHAR(40),
  dir_id INT,
  FOREIGN KEY(dir_id) REFERENCES Staffs(staff_id) ON DELETE SET NULL
);

CREATE TABLE Service (
  ser_id INT PRIMARY KEY,
  ser_name VARCHAR(40),
  source_shop INT,
  FOREIGN KEY(source_shop) REFERENCES Shop(shop_id) ON DELETE cascade 
);


-- When I run this line the dir_id VALUES related to this id in Shop table will be NULL.
delete from Staffs where staff_id = 10;

-- When I run this line the rows related this id in Service table will be deleted.
delete from Shop where shop_id = 2;


select * from Staffs;
select * from Shop;
select * from Service;






