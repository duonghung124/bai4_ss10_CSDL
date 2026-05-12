create database pharmacy_management;
use pharmacy_management;


create table pharmacy_inventory (
    inventory_id int auto_increment primary key,
    drug_name varchar(255),
    batch_number varchar(50),
    expiry_date date,
    quantity int
);



insert into pharmacy_inventory
(drug_name, batch_number, expiry_date, quantity)
values
('Paracetamol', 'B001', '2026-01-10', 500),
('Paracetamol Extra', 'B002', '2025-12-01', 300),
('Amoxicillin', 'B003', '2025-11-15', 200),
('Vitamin C', 'B004', '2027-05-20', 1000),
('Paracetamol 500mg', 'B005', '2025-10-05', 150);


explain
select *
from pharmacy_inventory
where drug_name = 'Paracetamol'
and expiry_date < '2026-01-01';

create index idx_drug_name
on pharmacy_inventory(drug_name);

create index idx_expiry_date
on pharmacy_inventory(expiry_date);


explain
select *
from pharmacy_inventory
where drug_name = 'Paracetamol'
and expiry_date < '2026-01-01';


drop index idx_drug_name on pharmacy_inventory;
drop index idx_expiry_date on pharmacy_inventory;



create index idx_drug_expiry
on pharmacy_inventory(drug_name, expiry_date);


explain
select *
from pharmacy_inventory
where drug_name = 'Paracetamol'
and expiry_date < '2026-01-01';


explain
select *
from pharmacy_inventory
where drug_name like '%Para%';

explain
select *
from pharmacy_inventory
where drug_name like 'Para%';



alter table pharmacy_inventory
add fulltext(drug_name);

select *
from pharmacy_inventory
where match(drug_name)
against('Paracetamol');

-- giải pháp tối ưu tìm kiếm nâng cao:
-- 1. sử dụng full-text index
-- 2. tránh dùng '%keyword%'
-- 3. thiết kế lại truy vấn tìm kiếm
-- 4. dùng elasticsearch nếu dữ liệu rất lớn