

CREATE TABLE `kategori` (
  `id_kategori` INT NOT NULL AUTO_INCREMENT,
  `nama_kategori` VARCHAR(20) DEFAULT NULL,
  PRIMARY KEY (`id_kategori`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `meja` (
  `nomor_meja` INT NOT NULL,
  `kapasitas` INT DEFAULT NULL,
  `status_meja` VARCHAR(10) DEFAULT NULL,
  PRIMARY KEY (`nomor_meja`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `menu` (
  `id_menu` INT NOT NULL AUTO_INCREMENT,
  `id_kategori` INT DEFAULT NULL,
  `nama_menu` VARCHAR(30) DEFAULT NULL,
  `deskripsi` VARCHAR(100) DEFAULT NULL,
  `harga` DECIMAL(10,2) DEFAULT NULL,
  `stok_status` TINYINT(1) DEFAULT NULL,
  `gambar` VARCHAR(20) DEFAULT NULL,
  PRIMARY KEY (`id_menu`),
  CONSTRAINT `cek_status` CHECK (`stok_status` in (0,1))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `pegawai` (
  `id_pegawai` VARCHAR(12) NOT NULL,
  `username` VARCHAR(50) DEFAULT NULL,
  `password` VARCHAR(255) DEFAULT NULL,
  `role` VARCHAR(10) DEFAULT NULL,
  PRIMARY KEY (`id_pegawai`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `pesanan` (
  `id_pesanan` INT NOT NULL AUTO_INCREMENT,
  `nomor_meja` INT DEFAULT NULL,
  `tanggal_jam` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `tipe_pesanan` VARCHAR(10) DEFAULT NULL,
  `total_harga` INT DEFAULT NULL,
  `status_pesanan` VARCHAR(10) DEFAULT NULL,
  PRIMARY KEY (`id_pesanan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `detail_pesanan` (
  `id_detail` INT NOT NULL AUTO_INCREMENT,
  `id_pesanan` INT DEFAULT NULL,
  `id_menu` INT DEFAULT NULL,
  `qty` INT DEFAULT NULL,
  `subtotal` INT DEFAULT NULL,
  `catatan` VARCHAR(100) DEFAULT NULL,
  PRIMARY KEY (`id_detail`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `pembayaran` (
  `id_pembayaran` INT NOT NULL AUTO_INCREMENT,
  `id_pesanan` INT DEFAULT NULL,
  `metode_bayar` VARCHAR(10) DEFAULT NULL,
  `jumlah_bayar` INT DEFAULT NULL,
  `kembalian` INT DEFAULT NULL,
  `waktu_bayar` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_pembayaran`),
  UNIQUE KEY `uk_id_pesanan` (`id_pesanan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;



INSERT INTO `kategori` (id_kategori, nama_kategori) VALUES 
(1, 'Makanan'),
(2, 'Minuman');

INSERT INTO `meja` (nomor_meja, kapasitas, status_meja) VALUES 
(1, 4, 'KOSONG'),
(2, 4, 'KOSONG'),
(3, 2, 'KOSONG'),
(4, 2, 'KOSONG'),
(5, 6, 'KOSONG'),
(6, 6, 'KOSONG');

INSERT INTO `menu` (id_menu, id_kategori, nama_menu, deskripsi, harga, stok_status, gambar) VALUES 
(1, 1, 'Rempello Sambal Goreng', 'Rempello Sambal Goreng enak', 10000.00, 1, 'rempello.jpg'),
(2, 1, 'Ayam Penyet', 'Ayam Penyet Gokil', 12000.00, 1, 'ayam_penyet.jpg'),
(3, 1, 'Ayam Kalasan', 'Ayam kalasan Gokil', 12000.00, 1, 'ayam_kalasan.jpg'),
(4, 1, 'Ikan Dencis', 'Ikan Dencis Gokil', 10000.00, 1, 'ikan_dencis.jpg'),
(5, 1, 'Telur Dadar', 'Telur Dadar Gokil', 10000.00, 1, 'telur_dadar.jpg'),
(6, 2, 'Teh Manis Dingin', 'Teh Manis Dingin Hebat', 6000.00, 1, 'teh_manis_dingin.jpg'),
(7, 2, 'Es Jeruk', 'Es Jeruk Hebat', 7000.00, 1, 'es_jeruk.jpg'),
(9, 2, 'Kopi Susu', 'Kopi Susu Hebat', 7000.00, NULL, 'kopi_susu.jpg'),
(10, 1, 'Ayam Sambal', 'Ayam Sambal Gokil', 12000.00, 1, 'ayam_sambal.jpg'),
(11, 2, 'Teh Botol Sosro', 'Teh Botol Sosro Hebat', 7000.00, 1, 'teh_botol_sosro.jpg');

INSERT INTO `pegawai` (id_pegawai, username, password, role) VALUES 
('PGW-001', 'Johannes', '$2y$12$0JS68vsa/K28XD.Jq/F0NuvOotk6.SaFKkBb9zFKYvDM3XxNR1Lxm', 'ADMIN'),
('PGW-002', 'Rafael', '$2y$12$UGMHbEykhosC3L37qxOCkucqKkbprzbowve1.ySiqIZ5W7ZGJBwwq', 'KASIR');




INSERT INTO `pesanan` (id_pesanan, nomor_meja, tanggal_jam, tipe_pesanan, total_harga, status_pesanan) VALUES 
(25, 1, STR_TO_DATE('10-MAY-26 05.19.37 AM', '%d-%b-%y %h.%i.%s %p'), 'Dine In', 11000, 'Selesai'),
(41, 3, STR_TO_DATE('10-MAY-26 01.15.05 PM', '%d-%b-%y %h.%i.%s %p'), 'Dine In', 11000, 'Selesai'),
(42, 2, STR_TO_DATE('10-MAY-26 01.16.43 PM', '%d-%b-%y %h.%i.%s %p'), 'Dine In', 13200, 'Selesai'),
(43, 0, STR_TO_DATE('10-MAY-26 01.17.29 PM', '%d-%b-%y %h.%i.%s %p'), 'Take Away', 13200, 'Selesai'),
(44, 0, STR_TO_DATE('10-MAY-26 01.25.26 PM', '%d-%b-%y %h.%i.%s %p'), 'Take Away', 13200, 'Selesai'),
(45, 3, STR_TO_DATE('10-MAY-26 01.26.25 PM', '%d-%b-%y %h.%i.%s %p'), 'Dine In', 13200, 'Selesai'),
(46, 0, STR_TO_DATE('10-MAY-26 01.26.43 PM', '%d-%b-%y %h.%i.%s %p'), 'Take Away', 11000, 'Selesai'),
(47, 3, STR_TO_DATE('11-MAY-26 12.58.35 PM', '%d-%b-%y %h.%i.%s %p'), 'Dine In', 26400, 'Selesai'),
(48, 4, STR_TO_DATE('11-MAY-26 03.02.08 PM', '%d-%b-%y %h.%i.%s %p'), 'Dine In', 13200, 'Selesai'),
(61, 2, STR_TO_DATE('11-MAY-26 11.20.40 PM', '%d-%b-%y %h.%i.%s %p'), 'Dine In', 15400, 'Selesai'),
(62, 4, STR_TO_DATE('11-MAY-26 11.34.53 PM', '%d-%b-%y %h.%i.%s %p'), 'Dine In', 29700, 'Selesai'),
(63, 1, STR_TO_DATE('12-MAY-26 01.06.44 AM', '%d-%b-%y %h.%i.%s %p'), 'Dine In', 26400, 'Selesai'),
(64, 3, STR_TO_DATE('12-MAY-26 01.07.17 AM', '%d-%b-%y %h.%i.%s %p'), 'Dine In', 26400, 'Selesai'),
(81, 4, STR_TO_DATE('19-MAY-26 12.56.13 AM', '%d-%b-%y %h.%i.%s %p'), 'Dine In', 52800, 'Selesai'),
(82, 4, STR_TO_DATE('19-MAY-26 01.15.00 AM', '%d-%b-%y %h.%i.%s %p'), 'Dine In', 40700, 'Selesai'),
(83, 3, STR_TO_DATE('19-MAY-26 01.39.46 AM', '%d-%b-%y %h.%i.%s %p'), 'Dine In', 27500, 'Selesai'),
(24, 1, STR_TO_DATE('10-MAY-26 05.17.17 AM', '%d-%b-%y %h.%i.%s %p'), 'Dine In', 22000, 'Selesai'),
(26, 1, STR_TO_DATE('10-MAY-26 09.31.20 AM', '%d-%b-%y %h.%i.%s %p'), 'Dine In', 13200, 'Selesai');

INSERT INTO `detail_pesanan` (id_pesanan, id_menu, qty, subtotal, catatan, id_detail) VALUES 
(25, 4, 1, 10000, NULL, 2),
(41, 4, 1, 10000, '-', 21),
(45, 3, 1, 12000, '-', 25),
(47, 3, 2, 24000, '-', 27),
(48, 3, 1, 12000, '-', 28),
(63, 3, 2, 24000, '-', 45),
(83, 2, 1, 12000, '-', 66),
(83, 6, 1, 6000, '-', 67),
(83, 9, 1, 7000, '-', 68),
(42, 2, 1, 12000, '-', 22),
(43, 2, 1, 12000, '-', 23),
(46, 4, 1, 10000, '-', 26),
(24, 4, 2, 20000, NULL, 1),
(44, 2, 1, 12000, '-', 24),
(61, 7, 2, 14000, '-', 41),
(62, 5, 1, 10000, '-', 42),
(62, 1, 1, 10000, '-', 43),
(62, 7, 1, 7000, '-', 44),
(81, 3, 4, 48000, '-', 61),
(82, 4, 1, 10000, '-', 62),
(82, 5, 1, 10000, '-', 63),
(82, 1, 1, 10000, '-', 64),
(82, 7, 1, 7000, '-', 65),
(26, 3, 1, 12000, NULL, 3),
(64, 3, 2, 24000, '-', 46);

INSERT INTO `pembayaran` (id_pesanan, metode_bayar, jumlah_bayar, kembalian, waktu_bayar, id_pembayaran) VALUES 
(25, 'Tunai', 20000, 9000, STR_TO_DATE('10-MAY-26 05.19.37 AM', '%d-%b-%y %h.%i.%s %p'), 3),
(41, 'Transfer', 70000, 59000, STR_TO_DATE('10-MAY-26 01.15.05 PM', '%d-%b-%y %h.%i.%s %p'), 5),
(45, 'Tunai', 70000, 56800, STR_TO_DATE('10-MAY-26 01.26.25 PM', '%d-%b-%y %h.%i.%s %p'), 9),
(47, 'Tunai', 50000, 23600, STR_TO_DATE('11-MAY-26 12.58.35 PM', '%d-%b-%y %h.%i.%s %p'), 11),
(48, 'Transfer', 70000, 56800, STR_TO_DATE('11-MAY-26 03.02.08 PM', '%d-%b-%y %h.%i.%s %p'), 12),
(63, 'Tunai', 70000, 43600, STR_TO_DATE('12-MAY-26 01.06.44 AM', '%d-%b-%y %h.%i.%s %p'), 23),
(83, 'Tunai', 100000, 72500, STR_TO_DATE('19-MAY-26 01.39.46 AM', '%d-%b-%y %h.%i.%s %p'), 43),
(42, 'Transfer', 78000, 64800, STR_TO_DATE('10-MAY-26 01.16.43 PM', '%d-%b-%y %h.%i.%s %p'), 6),
(43, 'Transfer', 50000, 36800, STR_TO_DATE('10-MAY-26 01.17.29 PM', '%d-%b-%y %h.%i.%s %p'), 7),
(46, 'Tunai', 50000, 39000, STR_TO_DATE('10-MAY-26 01.26.43 PM', '%d-%b-%y %h.%i.%s %p'), 10),
(24, 'Tunai', 50000, 28000, STR_TO_DATE('10-MAY-26 05.17.17 AM', '%d-%b-%y %h.%i.%s %p'), 2),
(44, 'Tunai', 70000, 56800, STR_TO_DATE('10-MAY-26 01.25.26 PM', '%d-%b-%y %h.%i.%s %p'), 8),
(61, 'Transfer', 70000, 54600, STR_TO_DATE('11-MAY-26 11.20.41 PM', '%d-%b-%y %h.%i.%s %p'), 21),
(62, 'Transfer', 100000, 70300, STR_TO_DATE('11-MAY-26 11.34.53 PM', '%d-%b-%y %h.%i.%s %p'), 22),
(81, 'Tunai', 80000, 27200, STR_TO_DATE('19-MAY-26 12.56.13 AM', '%d-%b-%y %h.%i.%s %p'), 41),
(82, 'Tunai', 100000, 59300, STR_TO_DATE('19-MAY-26 01.15.00 AM', '%d-%b-%y %h.%i.%s %p'), 42),
(26, 'Tunai', 50000, 36800, STR_TO_DATE('10-MAY-26 09.31.20 AM', '%d-%b-%y %h.%i.%s %p'), 4),
(64, 'Transfer', 100000, 73600, STR_TO_DATE('12-MAY-26 01.07.18 AM', '%d-%b-%y %h.%i.%s %p'), 24);