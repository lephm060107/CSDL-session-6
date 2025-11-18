create database Quanlythuvien0;
use Quanlythuvien0;

create table Tacgia(
	Matacgia int primary key auto_increment,
    Tentacgia varchar(100) not null,
    Quoctich varchar(50)
);
create table Docgia(
	Madocgia int primary key auto_increment,
    Tendocgia varchar(100) not null,
    Diachi varchar(255),
    Sodienthoai varchar(15) unique
);

insert into Tacgia (Tentacgia, Quoctich) values 
	('Nguyễn Nhật Ánh', 'Việt Nam'),

	('J.K. Rowling', 'Anh'),

	('Haruki Murakami', 'Nhật Bản'),

	('Dale Carnegie', 'Mỹ');
    
insert into Docgia (Tendocgia, Diachi, Sodienthoai) values
	('Nguyễn Văn A', '123 Đường ABC, Hà Nội', '0901234567'),

	('Trần Thị B', '456 Đường XYZ, TP.HCM', '0912345678'),

	('Lê Văn C', '789 Đường LMN, Đà Nẵng', '0923456789'),

	('Phạm Thị D', '101 Đường QRS, Hà Nội', '0934567890'),

	('Hoàng Văn E', '202 Đường UVW, Cần Thơ', '0945678901');
    
select * from Tacgia where Quoctich = 'Việt Nam';

select * from Docgia where Diachi = 'Hà Nội';

select Tendocgia, Sodienthoai from Docgia;

update Docgia
	set Diachi = '200 Đường XYZ, TP. Thủ Đức'
    where Madocgia = '2';

delete from Tacgia where Matacgia = '3';

create table Sach(
	Masach int primary key auto_increment,
    Tensach varchar(200) not null,
    Namxuatban int,
    Matacgia int,
    foreign key (Matacgia) references Tacgia(Matacgia)
);

insert into Sach (Tensach, Namxuatban, Matacgia) values
	('Cho tôi xin một vé đi tuổi thơ', 2008, 1),
	('Mắt biếc', 1990, 1),
	('Harry Potter và Hòn đá Phù thủy', 1997, 2),
	('Harry Potter và Phòng chứa Bí mật', 1998, 2),
	('Đắc nhân tâm', 1936, 4);
    
select * from Sach 
	where Namxuatban >= 1990 and Namxuatban = 2000;

select * from Sach
	where Tensach = 'Harry Potter và Hòn đá Phù thủy'
    or Tensach = 'Harry Potter và Phòng chứa Bí mật';
    
select * from Sach
	where Matacgia = '1' and Namxuatban > 2000;
    
select * from Sach 
	order by Namxuatban DESC;
    
select * from Sach
	order by Tendocgia; -- không cần ASC
    
create table Phieumuon(
	Maphieumuon int primary key auto_increment,
    Ngaymuon date not null,
    Ngaytra date null check (Ngaytra is null or Ngaytra >= Ngaymuon),
    Madocgia int,
    foreign key (Madocgia) references Docgia(Madocgia),
    Masach int,
	foreign key (Masach) references Sach(Masach)
);

alter table Sach
	add column Trangthai varchar(50);
    
update Sach
	set Trangthai = 'còn hàng'
    where Namxuatban < 2000;

update Sach
	set Trangthai = 'mới nhập'
    where Namxuatban >= 2000;
    
insert into Phieumuon (Madocgia, Masach, Ngaymuon, Ngaytra) values
	(1, 1, '2024-01-10', '2024-01-25'),
	(2, 3, '2024-02-15', NULL),
	(1, 2, '2024-03-01', '2024-03-15'),
	(3, 4, '2024-03-05', NULL),
	(5, 5, '2024-04-20', '2024-05-01');

select * from Phieumuon where Madocgia = '1';

select * from Phieumuon where Ngaytra = 'null';

select * from Phieumuon where Madocgia = 1 and Ngaytra = 'null';
-- Nếu QK có dòng -> chưa trả sách -> không xóa

delete from Phieumuon where Madocgia = 1;
    


    


    
