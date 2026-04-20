CREATE DATABASE bai1;
USE bai1;

CREATE TABLE restaurant (
    id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_name VARCHAR(200) NOT NULL,
    address VARCHAR(200) NOT NULL,
    rating DECIMAL(2,1) NOT NULL,
    district ENUM('Quận 1', 'Quận 2', 'Quận 3') NOT NULL
);


INSERT INTO restaurant (restaurant_name, address, rating, district) 
VALUES

('JOLIBEE', '15 Quang Trung', 4.1, 'Quận 3'),
('KFC', '20 Yên Nghĩa', 4.8, 'Quận 2'),
('TEXAS', '39 Phố Vọng', '3.6', 'Quận 1');

SELECT restaurant_name, address, rating
FROM restaurant
WHERE (district = 'Quận 1' OR district = 'Quận 3')
AND rating > 4.0
ORDER BY rating DESC;