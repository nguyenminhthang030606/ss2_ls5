create database Usser ;
use Usser; 

create table Vi (
	Mavi varchar(100) primary key,
    MaKH  varchar(100) unique not null,
    Sodu decimal (18,4) not null default 0,
    check (Sodu >= 0)
);
create table Giaodich (
	MaGD varchar (100)primary key,
    Mavii varchar (100) not null,
    LoaiGD varchar (20) not null,
    Sotien decimal (18,2) not null,
    ThoigianGD datetime default current_timestamp,
    Trangthai varchar (50) default 'cho xu ly',
    foreign key (Mavii) references Vi(Mavi),
    check (Sotien >=0 ),
	check (LoaiGD in ('nap','rut','thanh toan')),
    check (Trangthai in ('cho xu ly','thanh cong','that bai'))
);	