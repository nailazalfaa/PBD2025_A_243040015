-- menampilkan semua data pada tabel product
SELECT *
FROM Production.Product;

-- menampilkan Name, ProductNumber, dan ListPrice
SELECT Name, ProductNumber, ListPrice
FROM Production.Product;

-- menampilkan data menggunakan alias kolom
SELECT Name AS [Nama Barang], ListPrice AS 'Harga Jual'
FROM Production.Product;

-- menampilkan harga baru = ListPrice * 1.1
SELECT Name, ListPrice, (ListPrice * 1.1) AS HargaBaru
FROM Production.Product;

-- menampilkan data dengan menggabungkan string
SELECT Name + '(' + ProductNumber + ')' AS ProdukLengkap
FROM Production.Product;

-- filterisasi Data
-- menampilkan product yang berwarna blue
SELECT Name, Color, ListPrice
FROM Production.Product
WHERE Color = 'blue';

-- menampilkan data yang ListPrice nya lebih dari 1000
SELECT Name, ListPrice
FROM Production.Product
WHERE ListPrice > 1000;

-- menampilkan produk yang berwarna black DAN harganya diatas 500
SELECT Name, Color, ListPrice
FROM Production.Product
WHERE Color = 'black' AND ListPrice > 500;

-- menampilkan produk yang berwarna red, blue, ATAU black
SELECT Name, Color
FROM Production.Product
WHERE Color IN ('Red', 'Blue', 'Black')
ORDER BY Color DESC;

-- menampilkan data yang namanya mengandung kata 'Road'
SELECT Name, ProductNumber
FROM Production.Product
WHERE Name LIKE '%Road%';

-- AGREGASI dan Pengelompokan
-- menghitung total baris
SELECT COUNT(*) AS TotalProduk
FROM Production.Product;

-- menampilkan warna dan jumlahnya
SELECT Color, COUNT(*) AS JumlahProduk
FROM Production.Product
GROUP BY Color;

-- menghitung jumlah orderqty dan rata2 unit price dari tabel sales
SELECT ProductID, SUM(OrderQty) AS TotalTerjual, AVG(UnitPrice) AS RataRataHarga
FROM Sales.SalesOrderDetail
GROUP BY ProductID;

SELECT *
FROM Sales.SalesOrderDetail;

-- GROUPING lebih dari satu kelompok
SELECT Color, Size, COUNT(*) AS Jumlah
FROM Production.Product
GROUP BY Color, Size;

SELECT *
FROM Production.Product;

-- FILTER AGREGASI memakai HAVING
-- menampilkan warna dan jumlahnya tetapi jumlahnya lebih dari 2
SELECT Color, COUNT(*)  AS Jumlah
FROM Production.Product
GROUP BY Color
HAVING COUNT(*) > 2;

-- menampilkan warna yang lebih dari 500 dan jumlah warnanya lebih dari 1
SELECT Color, COUNT(*) AS Jumlah
FROM Production.Product
WHERE ListPrice > 500
GROUP BY Color
HAVING COUNT(*) > 1;

-- menampilkan data yang jumlah penjualannya lebih dari 10
SELECT ProductID, SUM(OrderQty) AS TotalQty
FROM Sales.SalesOrderDetail
GROUP BY ProductID
HAVING SUM(OrderQty) > 10;

-- menampilkan data yang rata2 qty nya kurang dari 2
SELECT SpecialOfferID,AVG(OrderQty) AS RataRataBeli
FROM Sales.SalesOrderDetail
GROUP BY SpecialOfferID
HAVING AVG(OrderQty) > 2;

-- menampilkan product yang harganya lebih dari 3000 memakai MAX
SELECT Color
FROM Production.Product
GROUP BY Color
HAVING MAx(ListPrice) > 3000;

SELECT Color, ListPrice
FROM Production.Product;

-- advance SELECT dan ORDER BY
-- menampilkan jobtitle dari tabel employee tapi tidak boleh ada duplikat
SELECT DISTINCT Jobtitle
FROM HumanResources.Employee;

SELECT Jobtitle
FROM HumanResources.Employee;

-- menampilkan produk yang termahal ke termurah
SELECT Name, ListPrice
FROM Production.Product
ORDER BY ListPrice DESC; --ASC (termurah ke termahal)

-- mengambil data 5 termahal
SELECT TOP 5 Name, ListPrice
FROM Production.Product
ORDER BY ListPrice DESC;

-- OFFSET FETCH
SELECT Name, ListPrice
FROM Production.Product
ORDER BY ListPrice DESC
OFFSET 2 ROWS
FETCH NEXT 4 ROWS ONLY;

SELECT Name, ListPrice
FROM Production.Product
ORDER BY ListPrice DESC

SELECT TOP 3 Color, SUM(ListPrice) AS TotalNilaiStok
FROM Production.Product
WHERE ListPrice > 0
GROUP BY Color
ORDER BY TotalNilaiStok DESC;


-- TUGAS MANDIRI --
-- 1.Tampilkan ProductID dan total uang yang didapat (LineTotal) dari produk tersebut.
SELECT ProductID, SUM(LineTotal) AS TotalUang
FROM Sales.SalesOrderDetail
GROUP BY ProductID;

--2.Hanya hitung transaksi yang OrderQty (jumlah beli) >= 2. 
SELECT ProductID,LineTotal
FROM Sales.SalesOrderDetail
WHERE OrderQty >= 2;

--3.Kelompokkan berdasarkan ProductID. 
SELECT ProductID,SUM(LineTotal) AS TotalUang
FROM Sales.SalesOrderDetail
WHERE OrderQty >= 2
GROUP BY ProductID;

--4. Filter agar hanya menampilkan produk yang total uangnya (SUM(LineTotal)) di atas $50,000. 
SELECT ProductID, SUM(LineTotal) AS TotalUang
FROM Sales.SalesOrderDetail
WHERE OrderQty >= 2
GROUP BY ProductID
HAVING SUM(LineTotal) > 5000; --tidak ada yang diatas 50.000 jadi saya ganti jadi 5.000

--5. Urutkan dari pendapatan tertinggi. 
SELECT ProductID, SUM(LineTotal) AS TotalUang
FROM Sales.SalesOrderDetail
WHERE OrderQty >= 2
GROUP BY ProductID
HAVING SUM(LineTotal) > 5000
ORDER BY TotalUang DESC;

--6. Ambil 10 produk teratas saja.
SELECT TOP 10 ProductID, SUM(LineTotal) AS TotalUang
FROM Sales.SalesOrderDetail
WHERE OrderQty >= 2
GROUP BY ProductID
HAVING SUM(LineTotal) > 5000
ORDER BY TotalUang DESC;
