CREATE DATABASE dtb_book3;
USE dtb_book3;

CREATE TABLE authors(
	author_id INT PRIMARY KEY AUTO_INCREMENT, 
    full_name VARCHAR(50) NOT NULL, 
    birth_year YEAR NOT NULL, 
    nationality VARCHAR(50) NOT NULL
);

CREATE TABLE books(
	id_book INT PRIMARY KEY AUTO_INCREMENT, 
    book_name VARCHAR(50) NOT NULL, 
    category VARCHAR(50) NOT NULL, 
    author_id INT,
    FOREIGN KEY (author_id) REFERENCES authors(author_id),
	price DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK( price >= 0), 
    publish_year YEAR NOT NULL
);

CREATE TABLE customers (
	id_cus INT PRIMARY KEY AUTO_INCREMENT, 
    full_name VARCHAR(100) NOT NULL, 
    email VARCHAR(50) NOT NULL UNIQUE, 
    phone VARCHAR(11) NOT NULL UNIQUE, 
    registration_date DATE DEFAULT(CURRENT_DATE)
);

INSERT INTO authors
VALUES (NULL,'Nguyen Van Minh Tin', 2007, 'Cong Hoa Sec' ),(NULL,'Phan Nguyen Gia Bao', 2007, 'Nhat Ban' ),(NULL,'Hoang Minh Quan', 2007, 'Cong Hoa Sec');

INSERT INTO books
VALUES (NULL, 'Vay Bat Toi Pham AU DAM', 'Trinh Tham', 1, 50000, 2025), (NULL, 'Co vo dam dang ', 'Van Hoc', 2, 100000, 2025), (NULL, 'Giai cuu nguoi vo bi bao hanh', 'Trinh Tham', 1, 50000, 2024), (NULL, 'Nguoi chong bat luc ', 'Van Hoc', 2, 100000, 2023), (NULL, ' Nguoi bo chong hoi xuan ', 'Van Hoc', 2, 100000, 2025), (NULL, 'Su benh hoan cua ke sat nhan', 'Trinh Tham', 1, 50000, 2025), (NULL, 'Ky nang sua ong nuoc', 'Ky Nang', 3, 550000, 2021), (NULL, 'Ky nang thut bon cau', 'Ky Nang', 3, 5550000, 2019), (NULL, 'Ky nang moc cua', 'Ky Nang', 3, 690000, 2015);

INSERT INTO customers
VALUES (NULL, 'Tran Quoc Tuan', 'tuanhocyeumonsinhly@gmail.com', '090696996', NULL), (NULL, 'NguyenDuyQuang', 'nguoithaydangcap@gmail.com', '09012345678', NULL), (NULL, 'Ha Ton Quyen', 'quyenquycaosang@gmail.com', '090696912', NULL), (NULL, 'Dang Tran Thuy Tien', 'tiendangtran2512@gmail.com', '0834252612', NULL), (NULL, 'Nguyen Ngoc Gia Bao', 'chiyeuminhthuytien@gmail.com', '0903044864', NULL);

INSERT INTO customers 
VALUES (NULL, 'Nguyen Minh Tuan', 'tuanhocyeumonsinhly@gmail.com', '0907788891', NULL);
-- Không chạy lệnh này được là do đã cài lệnh 'UNIQUE' ở lệnh tạo cột lưu giá trị email của từng customer, 
-- Khi dùng 'UNIQUE' mỗi giá trị được lưu là độc nhất và không được trùng lặp,
-- Lệnh trước đó đã lưu 1 customer có chứa email trùng với email được thêm trong lệnh mới, nên không thể thêm vào được.

SELECT * FROM books
WHERE category = 'Trinh Tham' AND price < 100000;

SELECT * FROM customers 
WHERE email LIKE '%@gmail.com';

SELECT * FROM books
ORDER BY price DESC
LIMIT 3;

UPDATE books
SET price = price * 0.9
WHERE publish_year < 2020;