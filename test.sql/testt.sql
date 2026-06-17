CREATE TABLE pinjaman (
 id_pinjaman NUMBER PRIMARY KEY,
 id_anggota NUMBER,
 tanggal_pinjam DATE,
 jumlah NUMBER,
 lama_angsuran NUMBER, -- misal: 12 bulan
 bunga NUMBER, -- dalam persen
 FOREIGN KEY (id_anggota) REFERENCES anggota(id_anggota)
);
