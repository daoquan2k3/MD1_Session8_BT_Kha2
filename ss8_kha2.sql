create table ss8_kha2.inventory (
    product_id serial primary key ,
    product_name varchar(100),
    quantity int
);


--1
CREATE OR REPLACE PROCEDURE ss8_kha2.check_stock(
    p_id INT,
    p_qty INT
) LANGUAGE plpgsql
AS $$
DECLARE
    current_stock INT;
BEGIN
    SELECT quantity INTO current_stock
    FROM ss8_kha2.inventory
    WHERE product_id = p_id;

    IF current_stock IS NULL THEN
        RAISE EXCEPTION 'Sản phẩm không tồn tại (ID: %)', p_id;
    END IF;

    IF current_stock < p_qty THEN
        RAISE EXCEPTION 'Không đủ hàng trong kho';
    END IF;

    RAISE NOTICE 'Đủ hàng: % (còn %, cần %)',
        'OK', current_stock, p_qty;
END;
$$;

--2
-- Đủ hàng → Thành công
CALL ss8_kha2.check_stock(1, 5);

-- Thiếu hàng → Lỗi
CALL ss8_kha2.check_stock(2, 10);
