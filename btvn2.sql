create database customer_management_db;

use customer_management_db;

create table customers(
	customer_id int primary key,
    fullname varchar(100),
    email varchar(100),
    age  int
);

-- trong bảng: email hiện đang thiếu constraint unique để kiểm tra xem email có bị trùng lập hay không và thiếu not null để ràng buộc khách hàng phải nhập email vào và không được để trống
-- về fullname cũng đang thiếu constraint not null để ràng buộc người dùng phải nhập tên vào không được để trống


alter table customers
add constraint uni_email unique(email);

alter table customers
modify email varchar(100) not null;

alter table customers 
modify fullname varchar(100) not null;

alter table customers
add constraint check_age check(age > 0 and age < 100);



