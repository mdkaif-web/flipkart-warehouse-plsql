CREATE OR REPLACE PROCEDURE place_order (
    p_product_id IN NUMBER,
    product_quantity IN NUMBER
)IS
    v_current_stock NUMBER;
BEGIN
    SELECT stock_quantity INTO v_current_stock 
    FROM product
    WHERE product_id = p_product_id;

    IF v_current_stock >= product_quantity THEN
        UPDATE product
        SET stock_quantity = stock_quantity - product_quantity
        WHERE product_id = p_product_id;

        DBMS_OUTPUT.PUT_LINE('Order placed successfully for product ID: ' || p_product_id);
    ELSE
        DBMS_OUTPUT.PUT_LINE('Insufficient stock for product ID: ' || p_product_id);
    END IF;

EXCEPTION 
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Product ID: ' || p_product_id || ' not found.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('An error occurred: ' || SQLERRM);
END;
/