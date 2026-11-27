CREATE DATABASE IF NOT EXISTS tasty_table CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE tasty_table;
CREATE TABLE IF NOT EXISTS categories (
 id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL
);
CREATE TABLE IF NOT EXISTS posts (
 id INT AUTO_INCREMENT PRIMARY KEY,
 title VARCHAR(200) NOT NULL,
 content TEXT NOT NULL,
 ingredients TEXT NOT NULL,
 instructions TEXT NOT NULL,
 category_id INT NOT NULL,
 status VARCHAR(20) NOT NULL DEFAULT 'published',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE CASCADE
);
INSERT INTO categories (name) VALUES ('Main Dishes'),('Desserts'),('Drinks') ON DUPLICATE KEY UPDATE name=name;
