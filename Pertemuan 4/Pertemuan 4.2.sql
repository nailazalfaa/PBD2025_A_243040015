USE KampusDB;

--CROSS JION
--Menampilkan semua kombinasi Mahasiswa dan Matakuliah
SELECT NamaMahasiswa FROM Mahasiswa
SELECT NamaMK FROM MataKuliah

SELECT M.NamaMahasiswa, MK.NamaMK
FROM Mahasiswa AS M
CROSS JOIN Matakuliah AS MK;

--Menampilkan semua kombinasi Dosen dan Ruangan
SELECT NamaDosen FROM Dosen 
SELECT KodeRuangan FROM Ruangan;

SELECT D.NamaDosen,R.KodeRuangan
FROM DOSEN D
CROSS JOIN Ruangan R;

-- LEFT JOIN
-- Menmaplikan semua mahasiswa, termasuk yang belum ambil krs
SELECT M.NamaMahasiswa, K.MataKuliahID
FROM Mahasiswa M
LEFT JOIN KRS K ON M.MahasiswaID = K.MahasiswaID;

--Menampilkan semua matakuliah, termasuk yang belum mempunyai jadwal
SELECT MK.NamaMK, J.Hari
FROM MataKuliah MK
LEFT JOIN JadwalKuliah J ON MK.MataKuliahID = J.MataKuliahID;

--RIGHT JOIN
--Menampilkan semua jadwal, walaupun tidak ada matakuliah
SELECT MK.NamaMK, J.Hari
FROM MataKuliah MK
RIGHT JOIN JadwalKuliah J ON MK.MataKuliahID = J.MataKuliahID;

--Menampilkan semua ruangan, apakah dipakai dijadwal atau tidak
SELECT R.KodeRuangan, J.Hari
FROM JadwalKuliah J
RIGHT JOIN Ruangan R ON J.RuanganID = R.RuanganID;

--INNER JOIN
--Menampilkan gabungan tabel mahasiswa + matakuliah melalui tabel KRS
SELECT M.NamaMahasiswa, MK.NamaMK
FROM KRS K
INNER JOIN Mahasiswa M ON K.MahasiswaID = M.MahasiswaID
INNER JOIN MataKuliah MK ON K.MataKuliahID = MK.MataKuliahID;

--Menampilkan matakuliah dan dosen pengampunya
SELECT MK.NamaMK, D.NamaDosen
FROM MataKuliah MK
INNER JOIN Dosen D ON MK.DosenID = D.DosenID;

--Menampilkan Jadwal lengkap MK + Dosen + Ruangan
SELECT MK.NamaMK, D.NamaDosen, R.KodeRuangan, J.Hari
FROM JadwalKuliah J
INNER JOIN MataKuliah MK ON J.MataKuliahID = MK.MataKuliahID
INNER JOIN Dosen D ON J.DosenID = D.DosenID
INNER JOIN Ruangan R ON J.RuanganID = R.RuanganID;

--Menampilkan nama mahasiswa, nama matakuliah, dan nilai akhir
SELECT M.NamaMahasiswa, MK.NamaMK, N.NilaiAkhir
FROM Nilai N
INNER JOIN Mahasiswa M ON N.MahasiswaID = M.MahasiswaID
INNER JOIN MataKuliah MK ON N.MataKuliahID = MK.MataKuliahID;

--Menampilkan dosen dan matakuliah yang diajar 
SELECT D.NamaDosen, MK.NamaMK
FROM Dosen D
INNER JOIN MataKuliah MK ON D.DosenID = MK.DosenID;

--SELF JOIN
--Mencari pasangan mahasiswa dari prodi yang sama
SELECT A.NamaMahasiswa AS Mahasiswa1,
		B.NamaMahasiswa AS Mahasiswa2,
		A.Prodi
FROM Mahasiswa A
INNER JOIN Mahasiswa B ON A.Prodi = B.Prodi
WHERE A.MahasiswaID < B.MahasiswaID; --agar tidak ada pasangan yang sama

---------------------------------
--LATIHAN
---------------------------------
--1.Tampilkan nama mahasiswa beserta prodi-nya dari tabel Mahasiswa,tetapi hanya mahasiswa yang memiliki nilai di tabel Nilai.
SELECT M.NamaMahasiswa, M.Prodi, N.NilaiAkhir
FROM Mahasiswa M 
INNER JOIN Nilai N ON M.MahasiswaID = N.MahasiswaID;

--2.Tampilkan nama dosen dan ruangan tempat dosen tersebut mengajar
SELECT D.NamaDosen, R.KodeRuangan
FROM Dosen D
INNER JOIN JadwalKuliah J ON D.DosenID = J.DosenID
INNER JOIN Ruangan R ON J.RuanganID = R.RuanganID;

--3. Tampilkan daftar mahasiswa yang mengambil suatu mata kuliah beserta nama mata kuliah dan dosen pengampu-nya.
SELECT M

--4. Tampilkan jadwal kuliah berisi nama mata kuliah, nama dosen, dan hari kuliah, tetapi tidak perlu menampilkan ruangan.
--5. Tampilkan nilai mahasiswa lengkap dengan nama mahasiswa, nama mata kuliah, nama dosen pengampu, dan nilai akhirnya.