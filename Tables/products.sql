CREATE TABLE product (
    product_id NUMBER PRIMARY KEY,
    product_name VARCHAR2(100) NOT NULL,
    stock_quantity NUMBER
);
insert into product values (101, 'Laptop', 50);
insert into product values (102, 'Smartphone', 100);

commit;