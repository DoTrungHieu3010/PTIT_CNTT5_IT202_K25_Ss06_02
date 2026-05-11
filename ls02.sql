/*
Trong SQL, khi sử dụng GROUP BY, ta đang thực hiện một phép toán gom nhóm: tất cả các dòng có cùng giá trị ở cột được chỉ định sẽ được gộp lại thành một nhóm
Sau đó ta có thể áp dụng các hàm tổng hợp để tính toán trên từng nhóm
*/

create database session06_02;
use session06_02;

create table rooms (
    id int auto_increment primary key,
    hotel_id int not null,
    room_name varchar(100),
    price_per_night decimal(18,2),
    status varchar(20)
);

insert into rooms (hotel_id, room_name, price_per_night, status) values
(1, 'phòng tiêu chuẩn', 500000, 'available'),
(1, 'phòng deluxe', 800000, 'available'),
(1, 'phòng suite', 1500000, 'available'),
(2, 'phòng đơn', 700000, 'available'),
(2, 'phòng đôi', 1200000, 'available'),
(3, 'phòng view biển', 900000, 'available'),
(3, 'phòng vip', 2000000, 'available');

select hotel_id, min(price_per_night) as 'min_price'
from rooms
group by hotel_id
order by 'min_price' asc;
