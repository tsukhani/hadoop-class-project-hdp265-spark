CREATE DATABASE IF NOT EXISTS retail;
USE retail;
DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
  order_id INT PRIMARY KEY AUTO_INCREMENT,
  order_ts TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  customer_id INT,
  country VARCHAR(2),
  item_id INT,
  qty INT,
  price DECIMAL(10,2)
);

DELIMITER $$
DROP PROCEDURE IF EXISTS populate_orders$$
CREATE PROCEDURE populate_orders(IN n INT)
BEGIN
  DECLARE i INT DEFAULT 0;
  WHILE i < n DO
    INSERT INTO orders(customer_id, country, item_id, qty, price)
    VALUES (
      FLOOR(RAND()*100000),
      ELT(FLOOR(1 + RAND()*5), 'US','MY','SG','IN','GB'),
      FLOOR(1 + RAND()*1000),
      1 + FLOOR(RAND()*5),
      ROUND(5 + RAND()*100, 2)
    );
    SET i = i + 1;
  END WHILE;
END$$
DELIMITER ;

CALL populate_orders(200000);
