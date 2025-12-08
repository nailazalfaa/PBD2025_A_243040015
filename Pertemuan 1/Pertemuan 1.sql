--membuat database
CREATE DATABASE UNPAS;

USE UNPAS;

--membuat table
CREATE TABLE Mahasiswa(
	nama VARCHAR(100),
	npm CHAR(9),
	alamat VARCHAR(100)
);

--mengubah table
--menambhakna kolom semester
ALTER TABLE Mahasiswa 
ADD semester CHAR(2);

--mengubah kolom alamat
ALTER TABLE Mahasiswa 
ALTER COLUMN alamat VARCHAR(50);

--mengecek struktur table
EXEC sp_help 'Mahasiswa';

--membuat table dosen
CREATE TABLE Dosen (
	nama VARCHAR(100) NOT NULL,
	nip CHAR(9),
	alamat VARCHAR(50),
	prodi VARCHAR(100)
);

--menghapus kolom
ALTER TABLE Dosen 
DROP COLUMN alamat;

--mengecek struktur table
EXEC sp_help 'Dosen ';

--nambahin constraint pada kolom
ALTER TABLE Mahasiswa 
ADD CONSTRAINT UQ_npm_mahasiswa UNIQUE (npm);

--menambahkan kolom nilai ditabel mahasiswa
ALTER TABLE Mahasiswa 
ADD nilai INT;

--menambahkan constraint default
ALTER TABLE Mahasiswa  
ADD CONSTRAINT DF_nilai_mahasiswa DEFAULT 100 FOR nilai;

--LATIHAN 3
CREATE DATABASE tokopedia;

USE tokopedia;

CREATE TABLE PesananHeader (
	PesananID INT IDENTITY(1,1) PRIMARY KEY,

	TanggalPesanan DATETIME2 NOT NULL,

	--ini adalah kolom Foreign Key
	PelangganID INT NOT NULL,

	StatusPesanan VARCHAR(10) NOT NULL,

	--mendefinisikan constraint FOREIGN KEY (out-of-line)

);

