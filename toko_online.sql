CREATE DATABASE toko_online;
\c toko_online;

CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100),
  username VARCHAR(50) UNIQUE,
  password TEXT NOT NULL,
  role VARCHAR(20) CHECK (role IN ('admin','kasir')),
  active BOOLEAN DEFAULT TRUE
);

CREATE TABLE categories (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL
);

CREATE TABLE products (
  id SERIAL PRIMARY KEY,
  title VARCHAR(150),
  author VARCHAR(100),
  publisher VARCHAR(100),
  year INT,
  price NUMERIC(12,2),
  stock INT,
  category_id INT REFERENCES categories(id)
);

CREATE TABLE transactions (
  id SERIAL PRIMARY KEY,
  customer_id INT NOT NULL,
  total_price NUMERIC(12,2) DEFAULT 0,
  created_at TIMESTAMP DEFAULT NOW(),
  CONSTRAINT fk_customer
    FOREIGN KEY (customer_id)
    REFERENCES customers (id)
    ON DELETE CASCADE
);

DROP TABLE IF EXISTS transaction_items CASCADE;

CREATE TABLE transaction_items (
  id SERIAL PRIMARY KEY,
  transaction_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL,
  price NUMERIC(12,2) NOT NULL,
  CONSTRAINT fk_transaction
    FOREIGN KEY (transaction_id)
    REFERENCES transactions (id)
    ON DELETE CASCADE,
  CONSTRAINT fk_product
    FOREIGN KEY (product_id)
    REFERENCES products (id)
    ON DELETE CASCADE
);



INSERT INTO users (name, username, password, role) VALUES
('Admin Toko', 'admin', 'admin123', 'admin'),
('Kasir 1', 'kasir1', 'kasir123', 'kasir');

INSERT INTO categories (name) VALUES
('Novel'), ('Komik'), ('Teknologi'), ('Pendidikan');

INSERT INTO products (title, author, publisher, year, price, stock, category_id)
VALUES
('Laskar Pelangi', 'Andrea Hirata', 'Bentang', 2005, 85000, 20, 1),
('Naruto Vol. 1', 'Masashi Kishimoto', 'Elex Media', 2000, 40000, 30, 2);

CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    alamat TEXT,
    no_telp VARCHAR(15),
    email VARCHAR(100)
);

INSERT INTO customers (nama, alamat, no_telp, email) VALUES
('Budi Santoso', 'Jl. Merdeka No. 12, Jakarta', '081234567890', 'budi@gmail.com'),
('Siti Rahma', 'Jl. Melati No. 5, Bandung', '081298765432', 'siti@gmail.com'),
('Andi Prasetyo', 'Jl. Diponegoro No. 9, Surabaya', '082145678901', 'andi@gmail.com'),
('Rina Wati', 'Jl. Mawar No. 7, Yogyakarta', '085612345678', 'rina@gmail.com'),
('Dewi Lestari', 'Jl. Cendana No. 10, Medan', '081377778888', 'dewi@gmail.com'),
('Eko Saputra', 'Jl. Mangga No. 3, Malang', '082233445566', 'eko@gmail.com');

INSERT INTO transactions (customer_id, product_id, quantity, total_price)
VALUES
(1, 1, 2, 170000),
(2, 2, 3, 150000);

SELECT * FROM transactions;

INSERT INTO categories (name) VALUES
('Novel'),
('Komik'),
('Teknologi'),
('Pendidikan'),
('Bisnis'),
('Sejarah'),
('Fiksi Ilmiah'),
('Sains'),
('Agama'),
('Hukum');

SELECT * FROM categories;


INSERT INTO products (title, author, publisher, year, price, stock, category_id) VALUES
('Laskar Pelangi', 'Andrea Hirata', 'Bentang', 2005, 85000, 20, 1),
('Naruto Vol. 1', 'Masashi Kishimoto', 'Elex Media', 2000, 40000, 30, 2),
('Pemrograman Python', 'Rina Sari', 'Informatika', 2021, 95000, 15, 3),
('Matematika SMA', 'Siti Handayani', 'Erlangga', 2019, 70000, 25, 4),
('Kewirausahaan Modern', 'Bambang Santoso', 'Andi Publisher', 2020, 88000, 18, 5),
('Sejarah Dunia', 'Nurul Azizah', 'Gramedia', 2018, 60000, 20, 6),
('Dune', 'Frank Herbert', 'Chilton Books', 1965, 120000, 10, 7),
('Fisika Dasar', 'Halliday & Resnick', 'Wiley', 2010, 150000, 8, 8),
('Tafsir Al-Misbah', 'Quraish Shihab', 'Lentera Hati', 2012, 175000, 12, 9),
('Hukum Pidana Indonesia', 'Sudarto', 'UI Press', 2011, 95000, 5, 10),
('Algoritma Pemrograman', 'Eko Kurniawan', 'Informatika', 2022, 89000, 9, 3),
('Bisnis Digital Era 5.0', 'Ari Nugroho', 'Andi Publisher', 2023, 99000, 6, 5),
('Sejarah Nusantara', 'Ahmad Faisal', 'Gramedia', 2015, 75000, 10, 6),
('Teknologi AI Modern', 'Dewi Ramadhani', 'Informatika', 2024, 115000, 8, 3),
('Novel Bumi', 'Tere Liye', 'Republika', 2014, 95000, 14, 1);

INSERT INTO users (username, password, role, name) VALUES
('kasir2', 'kasir123', 'kasir', 'Kasir B'),
('kasir3', 'kasir123', 'kasir', 'Kasir C'),
('kasir4', 'kasir123', 'kasir', 'Kasir D'),
('kasir5', 'kasir123', 'kasir', 'Kasir E');

SELECT id, username, password, role FROM users;

DELETE FROM users WHERE username = 'admin';

DELETE FROM users WHERE role = 'kasir';

SELECT id, nama, alamat, no_telp, email FROM customers;

ALTER TABLE products
DROP CONSTRAINT products_category_id_fkey,
ADD CONSTRAINT products_category_id_fkey
FOREIGN KEY (category_id)
REFERENCES categories(id)
ON DELETE CASCADE;

DROP TABLE IF EXISTS transactions CASCADE;
SELECT * FROM products;

DROP TABLE IF EXISTS transactions CASCADE;
DROP TABLE IF EXISTS transaction_details CASCADE;

