-- ======================================================
-- DATABASE TOKO BUKU (PostgreSQL)
-- ======================================================

-- 1. CREATE DATABASE
CREATE DATABASE Toko_Buku;

-- Gunakan database
\c toko_buku;

-- ======================================================
-- CREATE TABLE
-- ======================================================

CREATE TABLE admin (
    id_admin SERIAL PRIMARY KEY,
    nama_admin VARCHAR(100) NOT NULL,
    username VARCHAR(50) UNIQUE NOT NULL,
    password TEXT NOT NULL,
    tanggal_dibuat TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE kasir (
    id_kasir SERIAL PRIMARY KEY,
    nama_kasir VARCHAR(100) NOT NULL,
    username VARCHAR(50) UNIQUE NOT NULL,
    password TEXT NOT NULL,
    id_admin INT REFERENCES admin(id_admin) ON DELETE SET NULL,
    tanggal_dibuat TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE kategori_buku (
    id_kategori SERIAL PRIMARY KEY,
    nama_kategori VARCHAR(100) NOT NULL
);

CREATE TABLE buku (
    id_buku SERIAL PRIMARY KEY,
    judul VARCHAR(200) NOT NULL,
    pengarang VARCHAR(150),
    penerbit VARCHAR(150),
    tahun_terbit INT,
    stok INT DEFAULT 0,
    harga NUMERIC(12,2) NOT NULL,
    id_kategori INT REFERENCES kategori_buku(id_kategori) ON DELETE SET NULL,
    tanggal_ditambahkan TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE pelanggan (
    id_pelanggan SERIAL PRIMARY KEY,
    nama_pelanggan VARCHAR(100) NOT NULL,
    alamat TEXT,
    no_telp VARCHAR(20),
    email VARCHAR(100),
    tanggal_daftar TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE penjualan (
    id_penjualan SERIAL PRIMARY KEY,
    id_kasir INT REFERENCES kasir(id_kasir) ON DELETE SET NULL,
    id_pelanggan INT REFERENCES pelanggan(id_pelanggan) ON DELETE SET NULL,
    tanggal_penjualan TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total NUMERIC(12,2) DEFAULT 0,
    metode_pembayaran VARCHAR(50) CHECK (metode_pembayaran IN ('cash','debit','qris','transfer'))
);

CREATE TABLE detail_penjualan (
    id_detail SERIAL PRIMARY KEY,
    id_penjualan INT REFERENCES penjualan(id_penjualan) ON DELETE CASCADE,
    id_buku INT REFERENCES buku(id_buku) ON DELETE SET NULL,
    jumlah INT NOT NULL CHECK (jumlah > 0),
    subtotal NUMERIC(12,2)
);

-- ======================================================
-- TRIGGER UPDATE TOTAL PENJUALAN
-- ======================================================

CREATE OR REPLACE FUNCTION update_total_penjualan()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE penjualan
    SET total = (
        SELECT COALESCE(SUM(subtotal), 0)
        FROM detail_penjualan
        WHERE id_penjualan = NEW.id_penjualan
    )
    WHERE id_penjualan = NEW.id_penjualan;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_update_total_penjualan
AFTER INSERT OR UPDATE OR DELETE ON detail_penjualan
FOR EACH ROW EXECUTE FUNCTION update_total_penjualan();

-- ======================================================
-- INSERT DATA
-- ======================================================

-- Admin
INSERT INTO admin (nama_admin, username, password)
VALUES ('Super Admin', 'admin', 'admin123');

-- Kasir
INSERT INTO kasir (nama_kasir, username, password, id_admin)
VALUES 
('Kasir A', 'kasir1', 'pass1', 1),
('Kasir B', 'kasir2', 'pass2', 1);

-- Kategori Buku
INSERT INTO kategori_buku (nama_kategori)
VALUES 
('Novel'), ('Komik'), ('Teknologi'), ('Bisnis'), ('Pendidikan'),
('Anak-anak'), ('Ensiklopedia'), ('Agama'), ('Fiksi'), ('Biografi');

-- Buku (10 data)
INSERT INTO buku (judul, pengarang, penerbit, tahun_terbit, stok, harga, id_kategori) VALUES
('Laskar Pelangi', 'Andrea Hirata', 'Bentang Pustaka', 2005, 20, 85000, 1),
('Naruto Vol. 1', 'Masashi Kishimoto', 'Elex Media', 2000, 30, 40000, 2),
('Belajar JavaScript', 'Eko Kurniawan', 'Informatika', 2020, 15, 95000, 3),
('Dasar Manajemen', 'Philip Kotler', 'Gramedia', 2018, 10, 120000, 4),
('Matematika SMA', 'Tim Erlangga', 'Erlangga', 2022, 25, 70000, 5),
('Cerita Anak Pintar', 'Rina Wijaya', 'Tiga Serangkai', 2021, 40, 50000, 6),
('Ensiklopedia Dunia', 'Tim Penulis', 'Bhuana Ilmu Populer', 2019, 12, 150000, 7),
('Kisah Nabi', 'Ust. Ahmad', 'Mizan', 2023, 18, 80000, 8),
('Harry Potter 1', 'J.K. Rowling', 'Bloomsbury', 2001, 22, 100000, 9),
('Biografi Habibie', 'Tim Penulis', 'Kompas', 2017, 8, 90000, 10);

-- Pelanggan (10 data)
INSERT INTO pelanggan (nama_pelanggan, alamat, no_telp, email) VALUES
('Budi Santoso', 'Jl. Melati No.5', '08123456789', 'budi@gmail.com'),
('Siti Aminah', 'Jl. Mawar No.8', '08123451234', 'siti@yahoo.com'),
('Andi Pratama', 'Jl. Anggrek No.10', '08123456700', 'andi@mail.com'),
('Rina Kusuma', 'Jl. Kenanga No.2', '082111223344', 'rina@gmail.com'),
('Dedi Firmansyah', 'Jl. Jati No.11', '081222333444', 'dedi@mail.com'),
('Eka Nur', 'Jl. Cemara No.3', '081255566677', 'eka@yahoo.com'),
('Tono Subekti', 'Jl. Mawar No.12', '081266778899', 'tono@gmail.com'),
('Wulan Sari', 'Jl. Dahlia No.14', '081233344455', 'wulan@mail.com'),
('Lina Marlina', 'Jl. Flamboyan No.15', '081277788899', 'lina@gmail.com'),
('Rudi Hartono', 'Jl. Nusa Indah No.7', '081299900011', 'rudi@yahoo.com');

-- Penjualan (10 transaksi)
INSERT INTO penjualan (id_kasir, id_pelanggan, metode_pembayaran) VALUES
(1,1,'cash'),
(2,2,'qris'),
(1,3,'debit'),
(2,4,'transfer'),
(1,5,'cash'),
(1,6,'qris'),
(2,7,'cash'),
(1,8,'debit'),
(2,9,'cash'),
(1,10,'transfer');

-- Detail Penjualan (10 data)
INSERT INTO detail_penjualan (id_penjualan, id_buku, jumlah, subtotal) VALUES
(1,1,2,170000),
(2,2,1,40000),
(3,3,1,95000),
(4,4,2,240000),
(5,5,3,210000),
(6,6,1,50000),
(7,7,1,150000),
(8,8,2,160000),
(9,9,1,100000),
(10,10,1,90000);

-- ======================================================
-- SELECT, UPDATE, DELETE
-- ======================================================

-- SELECT semua tabel
SELECT * FROM admin;
SELECT * FROM kasir;
SELECT * FROM kategori_buku;
SELECT * FROM buku;
SELECT * FROM pelanggan;
SELECT * FROM penjualan;
SELECT * FROM detail_penjualan;

-- SELECT dengan JOIN (contoh laporan)
SELECT 
    p.id_penjualan,
    pl.nama_pelanggan,
    k.nama_kasir,
    b.judul,
    d.jumlah,
    d.subtotal,
    p.total,
    p.metode_pembayaran
FROM penjualan p
JOIN pelanggan pl ON p.id_pelanggan = pl.id_pelanggan
JOIN kasir k ON p.id_kasir = k.id_kasir
JOIN detail_penjualan d ON p.id_penjualan = d.id_penjualan
JOIN buku b ON d.id_buku = b.id_buku;

-- UPDATE data buku (ubah harga)
UPDATE buku SET harga = 95000 WHERE judul = 'Naruto Vol. 1';

-- DELETE pelanggan (hapus pelanggan dengan id tertentu)
DELETE FROM pelanggan WHERE id_pelanggan = 10;

-- INSERT pelanggan baru
INSERT INTO pelanggan (nama_pelanggan, alamat, no_telp, email)
VALUES ('Yeni Rahma', 'Jl. Anggrek No.9', '081233355577', 'yeni@gmail.com');

-- ======================================================
-- Selesai ✅
-- ======================================================
