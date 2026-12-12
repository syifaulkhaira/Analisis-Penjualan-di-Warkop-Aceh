# Analisis Penjualan Warkop di Banda Aceh dengan MySQL

Latihan SQL dengan studi kasus penjualan warkop. Data penjualan adalah **simulasi**. Harga minuman mengacu pada daftar harga hasil pencarian Google, dan harga makanan adalah perkiraan.

## Struktur Data
- `menu`: id_menu, nama_produk, kategori, harga (19 minuman dan 15 makanan)
- `penjualan`: id_penjualan, tanggal, id_menu, jumlah (Januari–Maret 2026)

## Pertanyaan Analisis
1. Berapa total pendapatan?
2. Apa lima produk terlaris?
3. Kategori mana yang paling menghasilkan?
4. Berapa pendapatan per bulan?

## Teknik SQL
CREATE TABLE, INSERT, FOREIGN KEY, JOIN, GROUP BY, ORDER BY, LIMIT, fungsi agregat (SUM), fungsi tanggal (MONTH)

## Cara Menjalankan
Buka `warkop_aceh.sql` di MySQL Workbench, lalu jalankan seluruh script.
