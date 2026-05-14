 create database logistics;
  use logistics;
  -- PHẦN 1: THIẾT KẾ CSDL & CHÈN DỮ LIỆU
  -- Thiết kế bảng 
     drop table if exists shippers;
   create table shippers (
   driver_id int primary key,
   full_name varchar(100) not null,
   phone_number varchar(50) not null unique,
   license_type varchar(50)  not null,
   rating float   check ( rating between 0 and 5.0) default 5.0
   );
  create table vehicle_details (
   vehicle_id int  primary key,
   driver_id int ,
   license_plate varchar(50) not null unique,
   vehicle_type enum('truck','motorbike', 'container'),
   max_payload int check( max_payload > 0),
   foreign key (driver_id) references shippers(driver_id)

  );
  create table shipments (
  shipment_id int primary key,
  product_name varchar(100) not null,
   actual_weight float check( actual_weight > 0),
   shipment_value int not null,
   shipment_status enum('In Transit', 'Delivered', 'Returned')
  );
  create table delivery_orders (
order_id int primary key ,
shipment_id int ,
driver_id int ,
vehicle_id int ,
assigned_time datetime default current_timestamp,
shipping_fee decimal(10,2),
order_status enum('Pending','Processing', 'Finished', 'Cancelled'),
foreign key (shipment_id) references shipments(shipment_id),
 foreign key (driver_id) references shippers(driver_id),
 foreign key (vehicle_id) references vehicle_details(vehicle_id)
 
  );
  
  create table delivery_log (
  log_id int primary key,
  order_id int,
  current_location varchar(100),
  log_time datetime ,
  note varchar(100),
 foreign key (order_id ) references delivery_orders(order_id)

  );
  
   insert into shippers
   values 
   (1, 'Nguyen Van An' , '0901234567' , 'C',4.8),
   (2, 'Tran Thi Binh',' 0912345678' ,'A2', 5.0),
   (3, 'Le Hoang Nam',' 0983456789', 'FC', 4.2),
   (4, 'Pham Minh Duc', '0354567890' , 'B2', 4.9),
   (5, 'Hoang Quoc Viet', '0775678901', 'C' ,4.7);


    insert into vehicle_details
    values 
    (101,1,'29C-123.45','truck', 3500),
    (102,2,'59A-888.88','motorbike',500),
    (103,3,'15R-999.99','container',32000),
    (104,4,'30F-111.22','truck',1500),
	(105,5,'43C-444.55','truck',5000);


    insert into shipments
     values 
  (5001,'Smart TV Samsung 55 inch',25.5,15000000,'In Transit'),
  (5002, 'Laptop Dell XPS',2.0, 35000000,'Delivered'),
  (5003,'Máy nén khí công nghiệp',450.0,120000000,'In Transit'),
  (5004,'Thùng trái cây nhập khẩu',115.0,2500000,'Returned'),
  (5005,'Máy giặt LG Inverter',70.0,9500000,'In Transit');


    insert into delivery_orders(order_id,shipment_id,driver_id,vehicle_id,assigned_time,shipping_fee,order_status)
    values 
    (9001,5001,1,101,'2024-05-20 08:00:00',2000000,'Processing'),
    (9002,5002,2,102,'2024-05-20 09:30:00',3500000,'Finished'),
    (9003,5003,3,103,'2024-05-20 10:15:00',2500000,'Processing'),
    (9004,5004,5,105,'2024-05-21 07:00:00',1500000,'Finished'),
    (9005,5005,4,104,'2024-05-21 08:45:00',2500000,'Pending');


   insert into delivery_log
   values
   (1,9001,'Kho tổng (Hà Nội)','2024-05-20 08:15:00','Rời kho'),
   (2,9001,'Trạm thu phí Phủ Lý','2024-05-20 10:00:00','Đang giao'),
   (3,9002,'Quận 1, TP.HCM','2024-05-20 10:30:00','Đã đến điểm đích'),
   (4,9003,'Cảng Hải Phòng','2024-05-21 11:00:00','Rời kho'),
   (5,9004,'Kho hoàn hàng (Đà Nẵng)','2024-05-21 14:00:00','Đã nhập kho trả hàng');
     -- PHẦN 2: TRUY VẤN DỮ LIỆU CƠ BẢN
     -- cau 1
     select license_plate,vehicle_type,max_payload
     from vehicle_details 
     where max_payload > 5000 or vehicle_type = 'Container';
     -- cau 2
     select full_name,phone_number
     from shippers
     where rating between 4.5 and 5.0 and
     phone_number like '090%';
     -- cau 3
     select *
     from shipments  
     order by shipment_value desc
     limit 2 offset 2;
     -- PHẦN 3: TRUY VẤN DỮ LIỆU NÂNG CAO
     select s.full_name,d.shipment_id,d.product_name, d.shipping_fee,d.assigned_time
     from shippers s
     join delivery_orders d
     on s.driver_id = d.driver_id;
     -- PHẦN 4: INDEX VÀ VIEW
    -- create index idx_shipment_status_value 
    -- on shipments(shipment_status,shipment_value);
         create view vw_driver_performance
         as
         select s.full_name , count(shipment_id), sum(shipping_fee)
         from shippers s
         join delivery_log d
         on s.
     -- PHẦN 5: TRIGGER
     create trigger  trg_after_delivery_finish
     after insert on delivery_log
     for each row
     begin
        update delivery_log
        set current_location = 'Destination Point'
            log_time = current_timestamp
            note 'Delivery Completed Successfully'
		

            
        
     

     
     
     
     
     
     
     

   