CREATE TABLE inventory_alert (
    alert_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id NUMBER,
    alert_message VARCHAR2(255) NOT NULL,
    alert_time TIMESTAMP
);
