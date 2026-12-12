CREATE DATABASE warkop_aceh;
USE warkop_aceh;

CREATE TABLE menu (
    id_menu     INT PRIMARY KEY,
    nama_produk VARCHAR(50) NOT NULL,
    kategori    VARCHAR(20) NOT NULL,
    harga       INT NOT NULL
);

CREATE TABLE penjualan (
    id_penjualan INT AUTO_INCREMENT PRIMARY KEY,
    tanggal      DATE NOT NULL,
    id_menu      INT NOT NULL,
    jumlah       INT NOT NULL,
    FOREIGN KEY (id_menu) REFERENCES menu(id_menu)
);

INSERT INTO menu (id_menu, nama_produk, kategori, harga) VALUES
(1,'Kopi hitam pancong','Minuman',5000),
(2,'Kopi hitam besar panas','Minuman',7000),
(3,'Kopi hitam dingin','Minuman',8000),
(4,'Sanger panas','Minuman',8000),
(5,'Sanger dingin','Minuman',10000),
(6,'Sanger espresso panas','Minuman',12000),
(7,'Sanger espresso dingin','Minuman',14000),
(8,'Kupi khop','Minuman',10000),
(9,'Teh manis panas','Minuman',5000),
(10,'Teh manis dingin','Minuman',6000),
(11,'Teh tarik panas','Minuman',8000),
(12,'Teh tarik dingin','Minuman',10000),
(13,'Teh hijau tarik dingin','Minuman',12000),
(14,'Timun serut','Minuman',8000),
(15,'Jeruk peras','Minuman',8000),
(16,'Milo panas','Minuman',8000),
(17,'Milo dingin','Minuman',10000),
(18,'Kopi Milo dingin','Minuman',12000),
(19,'Teh Susu Telur (TST)','Minuman',15000),
(20,'Mie Aceh goreng','Makanan',15000),
(21,'Mie Aceh kuah','Makanan',15000),
(22,'Mie Aceh daging','Makanan',25000),
(23,'Nasi gurih','Makanan',12000),
(24,'Nasi goreng Aceh','Makanan',15000),
(25,'Martabak telur Aceh','Makanan',12000),
(26,'Roti cane','Makanan',8000),
(27,'Roti bakar','Makanan',10000),
(28,'Roti selai samahani','Makanan',7000),
(29,'Timphan','Makanan',3000),
(30,'Pulut panggang','Makanan',3000),
(31,'Kue adee','Makanan',5000),
(32,'Pisang goreng','Makanan',10000),
(33,'Indomie rebus telur','Makanan',12000),
(34,'Lontong sayur','Makanan',12000);

INSERT INTO penjualan (tanggal, id_menu, jumlah) VALUES
('2026-01-04',4,28),
('2026-01-04',12,12),
('2026-01-04',16,30),
('2026-01-04',24,14),
('2026-01-04',28,6),
('2026-01-11',1,21),
('2026-01-11',9,5),
('2026-01-11',13,23),
('2026-01-11',21,7),
('2026-01-11',25,25),
('2026-01-11',33,9),
('2026-01-18',6,24),
('2026-01-18',10,16),
('2026-01-18',18,26),
('2026-01-18',22,18),
('2026-01-18',30,28),
('2026-01-18',34,20),
('2026-01-25',3,17),
('2026-01-25',7,9),
('2026-01-25',15,19),
('2026-01-25',19,11),
('2026-01-25',27,21),
('2026-01-25',31,13),
('2026-02-07',8,25),
('2026-02-07',12,17),
('2026-02-07',20,27),
('2026-02-07',24,19),
('2026-02-07',32,29),
('2026-02-14',5,18),
('2026-02-14',9,10),
('2026-02-14',17,20),
('2026-02-14',21,12),
('2026-02-14',29,22),
('2026-02-14',33,14),
('2026-02-21',2,11),
('2026-02-21',6,29),
('2026-02-21',14,13),
('2026-02-21',18,5),
('2026-02-21',26,15),
('2026-02-21',30,7),
('2026-02-28',3,22),
('2026-02-28',11,6),
('2026-02-28',15,24),
('2026-02-28',23,8),
('2026-02-28',27,26),
('2026-03-03',7,19),
('2026-03-03',11,11),
('2026-03-03',19,21),
('2026-03-03',23,13),
('2026-03-03',31,23),
('2026-03-10',4,12),
('2026-03-10',8,30),
('2026-03-10',16,14),
('2026-03-10',20,6),
('2026-03-10',28,16),
('2026-03-10',32,8),
('2026-03-17',1,5),
('2026-03-17',5,23),
('2026-03-17',13,7),
('2026-03-17',17,25),
('2026-03-17',25,9),
('2026-03-17',29,27),
('2026-03-24',2,16),
('2026-03-24',10,26),
('2026-03-24',14,18),
('2026-03-24',22,28),
('2026-03-24',26,20),
('2026-03-24',34,30);

SELECT * from penjualan;
SELECT * FROM menu;

-- 1. Total pendapatan
SELECT SUM(p.jumlah * m.harga) AS total_pendapatan
FROM penjualan p
JOIN menu m ON p.id_menu = m.id_menu;

-- 2. Lima produk terlaris
SELECT m.nama_produk, SUM(p.jumlah) AS total_terjual
FROM penjualan p
JOIN menu m ON p.id_menu = m.id_menu
GROUP BY m.id_menu, m.nama_produk
ORDER BY total_terjual DESC, m.nama_produk
LIMIT 5;

-- 3. Pendapatan per kategori
SELECT m.kategori, SUM(p.jumlah * m.harga) AS pendapatan
FROM penjualan p
JOIN menu m ON p.id_menu = m.id_menu
GROUP BY m.kategori
ORDER BY pendapatan DESC;

-- 4. Pendapatan per bulan
SELECT MONTH(p.tanggal) AS bulan, SUM(p.jumlah * m.harga) AS pendapatan
FROM penjualan p
JOIN menu m ON p.id_menu = m.id_menu
GROUP BY MONTH(p.tanggal)
ORDER BY bulan;
 
 






