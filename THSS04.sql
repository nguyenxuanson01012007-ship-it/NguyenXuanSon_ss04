CREATE DATABASE ShopManager ;

USE ShopManager;

CREATE TABLE Categories (
	category_id INT PRIMARY KEY AUTO_INCREMENT ,
    category_name VARCHAR(50) NOT NULL 
);

CREATE TABLE Product (
	product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK(price > 0) ,
    stock INT NOT NULL CHECK(stock >= 0),
    category_id INT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

INSERT INTO Categories(category_name)
VALUES
    ("Điện tử"),
    ("Thời trang");

INSERT INTO Product (product_name,price,stock,category_id)
VALUES
	("iPhone 15",25000000,10,1),
	("SamsungS23",20000000,5,1),
    ("Áosơminam",500000,50,2),
    ("Giàythểthao",1200000,20,2);
    
UPDATE Product 
SET price = 26000000
WHERE product_name = "iPhone 15";

UPDATE Product
SET stock = stock + 10
WHERE category_id = 1;

DELETE FROM product 
WHERE product_id = 4;

DELETE FROM product 
WHERE price < 1000000;

SELECT * FROM Product;

SELECT * FROM Product WHERE stock > 15;

    
