CREATE OR REPLACE TRIGGER low_stock_alert
AFTER UPDATE OF stock_quantity ON product
FOR EACH ROW
BEGIN
    IF :NEW.stock_quantity < 5 THEN
        INSERT INTO inventory_alert (product_id, alert_message, alert_time)
        VALUES (:NEW.product_id, 'Low stock alert! Currently quantity is  '|| :NEW.stock_quantity, SYSTIMESTAMP);
    END IF;
END;
/