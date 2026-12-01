-- =====================================================
-- AAMAKO SAREE - DATABASE SCHEMA
-- =====================================================
-- Local MySQL ma chalaune:
--   mysql -u root -p < schema.sql
-- Yo file le "aamako_saree" database banauchha.
-- Restaurant / menu / food ko kunai table chhaina.
-- =====================================================

SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS aamako_saree
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE aamako_saree;
SET NAMES utf8mb4;

-- ---------- Users ----------
CREATE TABLE IF NOT EXISTS Users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  phone VARCHAR(20) DEFAULT NULL,
  created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP
);

-- ---------- Addresses ----------
CREATE TABLE IF NOT EXISTS Addresses (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  address VARCHAR(255) NOT NULL,
  city VARCHAR(100) NOT NULL,
  postal_code VARCHAR(20) DEFAULT NULL,
  phone VARCHAR(20) DEFAULT NULL,
  created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES Users(id)
);

-- ---------- Saree collections ----------
CREATE TABLE IF NOT EXISTS Categories (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(150) NOT NULL,
  description VARCHAR(255) DEFAULT NULL
);

-- ---------- Sarees ----------
CREATE TABLE IF NOT EXISTS Sarees (
  id INT AUTO_INCREMENT PRIMARY KEY,
  category_id INT NOT NULL,
  name VARCHAR(150) NOT NULL,
  description VARCHAR(255) DEFAULT NULL,
  price DECIMAL(10,2) NOT NULL,
  image VARCHAR(255) DEFAULT NULL,
  created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (category_id) REFERENCES Categories(id)
);

-- ---------- Orders ----------
CREATE TABLE IF NOT EXISTS Orders (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  total_amount DECIMAL(10,2) NOT NULL,
  status VARCHAR(50) DEFAULT 'Pending',
  created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES Users(id)
);

CREATE TABLE IF NOT EXISTS OrderItems (
  id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  saree_id INT NOT NULL,
  quantity INT NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (order_id) REFERENCES Orders(id),
  FOREIGN KEY (saree_id) REFERENCES Sarees(id)
);

-- ---------- Payments ----------
CREATE TABLE IF NOT EXISTS Payments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  method VARCHAR(50) NOT NULL,
  status VARCHAR(50) DEFAULT 'Pending',
  paid_at TIMESTAMP NULL DEFAULT NULL,
  FOREIGN KEY (order_id) REFERENCES Orders(id)
);

-- ---------- Delivery ----------
CREATE TABLE IF NOT EXISTS DeliveryDrivers (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  phone VARCHAR(20) NOT NULL,
  vehicle_type VARCHAR(50) DEFAULT NULL,
  vehicle_number VARCHAR(50) DEFAULT NULL,
  status VARCHAR(50) DEFAULT 'Available',
  created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS Deliveries (
  id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  driver_id INT DEFAULT NULL,
  status VARCHAR(50) DEFAULT 'Assigned',
  pickup_time TIMESTAMP NULL DEFAULT NULL,
  delivery_time TIMESTAMP NULL DEFAULT NULL,
  created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (order_id) REFERENCES Orders(id),
  FOREIGN KEY (driver_id) REFERENCES DeliveryDrivers(id)
);

-- ---------- Reviews & favorites ----------
CREATE TABLE IF NOT EXISTS Reviews (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  saree_id INT NOT NULL,
  rating INT NOT NULL,
  comment TEXT,
  created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES Users(id),
  FOREIGN KEY (saree_id) REFERENCES Sarees(id)
);

CREATE TABLE IF NOT EXISTS Favorites (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  saree_id INT NOT NULL,
  created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY user_saree (user_id, saree_id),
  FOREIGN KEY (user_id) REFERENCES Users(id),
  FOREIGN KEY (saree_id) REFERENCES Sarees(id)
);

-- =====================================================
-- SAREE DATA (menu.html sanga milne)
-- =====================================================

INSERT IGNORE INTO Categories (id, name, description) VALUES
(1, 'Yo Saree lagaye paxi lastai dami dekhinxau', 'लाएपछि look नै change हुने stylish saree'),
(2, 'Yo Saree ma chwakha Dekhinxeu', 'Simple तर छ्वाक्क देखिने collection'),
(3, 'Timile launai parne Saree', 'Wardrobe मा हुनैपर्ने timeless designs'),
(4, 'Hot Saree', 'Party, function र special night का लागि');

INSERT IGNORE INTO Sarees (id, category_id, name, description, price, image) VALUES
(1, 1, 'Royal Red Saree', 'Bold red saree with golden border', 4200, '/assets/sarees/saree-01.JPG'),
(2, 1, 'Wine Beauty Saree', 'Elegant wine shade for evening look', 4800, '/assets/sarees/saree-02.JPG'),
(3, 1, 'Maroon Queen Saree', 'Classic maroon party collection', 4500, '/assets/sarees/saree-03.JPG'),
(4, 1, 'Ruby Shine Saree', 'Rich ruby tone with beautiful work', 5200, '/assets/sarees/saree-04.JPG'),
(5, 2, 'Pink Glow Saree', 'Soft pink shade with delicate border', 3900, '/assets/sarees/saree-05.JPG'),
(6, 2, 'Sky Blue Saree', 'Fresh blue look for daytime', 4100, '/assets/sarees/saree-06.JPG'),
(7, 2, 'Peach Charm Saree', 'Warm peach tone with elegant finish', 4300, '/assets/sarees/saree-07.JPG'),
(8, 2, 'Lavender Grace Saree', 'Modern lavender festive saree', 4600, '/assets/sarees/saree-08.JPG'),
(9, 3, 'Classic Green Saree', 'Traditional green with golden detail', 4000, '/assets/sarees/saree-09.JPG'),
(10, 3, 'Purple Classic Saree', 'Deep purple premium collection', 4700, '/assets/sarees/saree-10.JPG'),
(11, 3, 'Mustard Silk Saree', 'Warm mustard festive style', 4400, '/assets/sarees/saree-11.JPG'),
(12, 3, 'Teal Elegance Saree', 'Teal shade with rich border', 4900, '/assets/sarees/saree-12.JPG'),
(13, 4, 'Hot Magenta Saree', 'Statement magenta party look', 5100, '/assets/sarees/saree-13.JPG'),
(14, 4, 'Black Gold Saree', 'Black and gold glamorous style', 5600, '/assets/sarees/saree-14.JPG'),
(15, 4, 'Royal Purple Saree', 'Bold purple premium party saree', 5400, '/assets/sarees/saree-15.JPG'),
(16, 4, 'Hot Orange Saree', 'Bright orange celebration look', 5000, '/assets/sarees/saree-16.JPG');
