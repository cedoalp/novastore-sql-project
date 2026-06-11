-- ============================================================
--  NovaStore E-Ticaret Veri Yönetim Sistemi
--  Proje SQL Dosyası
-- ============================================================


-- ============================================================
-- BÖLÜM 1: VERİ TABANI TASARIMI (DDL)
-- ============================================================

-- 1. Veri Tabanı Oluşturma
CREATE DATABASE NovaStoreDB;
GO

USE NovaStoreDB;
GO

-- ----------------------------------------
-- A. Tablo: Categories (Kategoriler)
-- ----------------------------------------
CREATE TABLE Categories (
    CategoryID   INT          IDENTITY(1,1) PRIMARY KEY,
    CategoryName VARCHAR(50)  NOT NULL
);
GO

-- ----------------------------------------
-- B. Tablo: Customers (Müşteriler)
-- ----------------------------------------
CREATE TABLE Customers (
    CustomerID INT          IDENTITY(1,1) PRIMARY KEY,
    FullName   VARCHAR(50)  NOT NULL,
    City       VARCHAR(20),
    Email      VARCHAR(100) UNIQUE NOT NULL
);
GO

-- ----------------------------------------
-- C. Tablo: Products (Ürünler)
-- ----------------------------------------
CREATE TABLE Products (
    ProductID   INT           IDENTITY(1,1) PRIMARY KEY,
    ProductName VARCHAR(100)  NOT NULL,
    Price       DECIMAL(10,2),
    Stock       INT           DEFAULT 0,
    CategoryID  INT,
    CONSTRAINT FK_Products_Categories FOREIGN KEY (CategoryID)
        REFERENCES Categories(CategoryID)
);
GO

-- ----------------------------------------
-- D. Tablo: Orders (Siparişler)
-- ----------------------------------------
CREATE TABLE Orders (
    OrderID     INT           IDENTITY(1,1) PRIMARY KEY,
    CustomerID  INT,
    OrderDate   DATETIME      DEFAULT GETDATE(),
    TotalAmount DECIMAL(10,2),
    CONSTRAINT FK_Orders_Customers FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID)
);
GO

-- ----------------------------------------
-- E. Tablo: OrderDetails (Sipariş Detayları)
-- ----------------------------------------
CREATE TABLE OrderDetails (
    DetailID  INT IDENTITY(1,1) PRIMARY KEY,
    OrderID   INT,
    ProductID INT,
    Quantity  INT,
    CONSTRAINT FK_OrderDetails_Orders   FOREIGN KEY (OrderID)
        REFERENCES Orders(OrderID),
    CONSTRAINT FK_OrderDetails_Products FOREIGN KEY (ProductID)
        REFERENCES Products(ProductID)
);
GO


-- ============================================================
-- BÖLÜM 2: VERİ GİRİŞİ (DML - INSERT)
-- ============================================================

-- ----------------------------------------
-- Görev 1: 5 Kategori Ekle
-- ----------------------------------------
INSERT INTO Categories (CategoryName) VALUES
    ('Elektronik'),
    ('Giyim'),
    ('Kitap'),
    ('Kozmetik'),
    ('Ev ve Yaşam');
GO

-- ----------------------------------------
-- Görev 2: 12 Ürün Ekle (her kategoriye 2-3 ürün)
-- Ürün ID sırası: 1-3 Elektronik, 4-6 Giyim,
--                 7-8 Kitap, 9-10 Kozmetik, 11-12 Ev ve Yaşam
-- ----------------------------------------
INSERT INTO Products (ProductName, Price, Stock, CategoryID) VALUES
    -- Elektronik (CategoryID = 1)
    ('Bluetooth Kulaklık',   549.90,  35, 1),   -- ProductID = 1
    ('Akilli Saat',         1299.00,  18, 1),   -- ProductID = 2
    ('USB-C Hub',            349.50,   8, 1),   -- ProductID = 3
    -- Giyim (CategoryID = 2)
    ('Slim Fit Jean',        399.00,  50, 2),   -- ProductID = 4
    ('Pamuklu Tisort',       129.90,  75, 2),   -- ProductID = 5
    ('Spor Ayakkabi',        799.00,  22, 2),   -- ProductID = 6
    -- Kitap (CategoryID = 3)
    ('Roman: Karanlik Yol',   89.00,  40, 3),   -- ProductID = 7
    ('Bilim: Evrenin Sirri',  65.00,  60, 3),   -- ProductID = 8
    -- Kozmetik (CategoryID = 4)
    ('Nemlendirici Krem',    219.00,  12, 4),   -- ProductID = 9
    ('Gunes Kremi SPF50',    149.90,   5, 4),   -- ProductID = 10
    -- Ev ve Yaşam (CategoryID = 5)
    ('Kahve Makinesi',      1899.00,  15, 5),   -- ProductID = 11
    ('Bambu Kesme Tahtasi',  189.00,  30, 5);   -- ProductID = 12
GO

-- ----------------------------------------
-- Görev 3: 6 Müşteri Kaydı
-- ----------------------------------------
INSERT INTO Customers (FullName, City, Email) VALUES
    ('Ahmet Yilmaz',  'Istanbul', 'ahmet.yilmaz@email.com'),   -- CustomerID = 1
    ('Zeynep Kaya',   'Ankara',   'zeynep.kaya@email.com'),    -- CustomerID = 2
    ('Mehmet Demir',  'Izmir',    'mehmet.demir@email.com'),   -- CustomerID = 3
    ('Ayse Celik',    'Bursa',    'ayse.celik@email.com'),     -- CustomerID = 4
    ('Can Arslan',    'Antalya',  'can.arslan@email.com'),     -- CustomerID = 5
    ('Fatma Sahin',   'Istanbul', 'fatma.sahin@email.com');    -- CustomerID = 6
GO

-- ----------------------------------------
-- Görev 4: 10 Sipariş
-- TotalAmount = sipariş içindeki ürünlerin (Fiyat x Adet) toplamı
-- ----------------------------------------
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
    (1, '2025-01-10',  679.80),   -- OrderID = 1  : Ahmet -> Kulaklık(549.90) + Tisort(129.90)
    (2, '2025-01-15',  399.00),   -- OrderID = 2  : Zeynep -> Jean(399.00)
    (3, '2025-02-03', 3198.00),   -- OrderID = 3  : Mehmet -> Kahve Makinesi(1899.00) + Akilli Saat(1299.00)
    (1, '2025-02-20',  349.50),   -- OrderID = 4  : Ahmet -> USB-C Hub(349.50)
    (4, '2025-03-01',  154.00),   -- OrderID = 5  : Ayse -> Roman(89.00) + Bilim(65.00)
    (5, '2025-03-15', 1299.00),   -- OrderID = 6  : Can -> Akilli Saat(1299.00)
    (6, '2025-04-05',  368.90),   -- OrderID = 7  : Fatma -> Nemlendirici(219.00) + Gunes Kremi(149.90)
    (2, '2025-04-22', 1899.00),   -- OrderID = 8  : Zeynep -> Kahve Makinesi(1899.00)
    (3, '2025-05-10',  938.90),   -- OrderID = 9  : Mehmet -> Kulaklık(549.90) + Spor Ayakkabi(389.00... 799/2? hayır tek adet) -> 549.90+389.00
    (1, '2025-06-01',  799.00);   -- OrderID = 10 : Ahmet -> Spor Ayakkabi(799.00)
GO

-- Sipariş 9 düzeltmesi: Mehmet -> Kulaklık(549.90) + Bambu Tahtası(189.00) = 738.90
UPDATE Orders SET TotalAmount = 738.90 WHERE OrderID = 9;
GO

INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES
    (1,  1, 1),   -- Sipariş 1 : Bluetooth Kulaklık x1
    (1,  5, 1),   -- Sipariş 1 : Pamuklu Tisort x1
    (2,  4, 1),   -- Sipariş 2 : Slim Fit Jean x1
    (3, 11, 1),   -- Sipariş 3 : Kahve Makinesi x1
    (3,  2, 1),   -- Sipariş 3 : Akilli Saat x1
    (4,  3, 1),   -- Sipariş 4 : USB-C Hub x1
    (5,  7, 1),   -- Sipariş 5 : Roman x1
    (5,  8, 1),   -- Sipariş 5 : Bilim Kitabi x1
    (6,  2, 1),   -- Sipariş 6 : Akilli Saat x1
    (7,  9, 1),   -- Sipariş 7 : Nemlendirici Krem x1
    (7, 10, 1),   -- Sipariş 7 : Gunes Kremi x1
    (8, 11, 1),   -- Sipariş 8 : Kahve Makinesi x1
    (9,  1, 1),   -- Sipariş 9 : Bluetooth Kulaklık x1
    (9, 12, 1),   -- Sipariş 9 : Bambu Kesme Tahtasi x1
    (10, 6, 1);   -- Sipariş 10: Spor Ayakkabi x1
GO


-- ============================================================
-- BÖLÜM 3: SORGULAMA VE ANALİZ (DQL)
-- ============================================================

-- ----------------------------------------
-- Sorgu 1: Stok miktarı 20'den az olan ürünler
--          (azalan stok sırasına göre)
-- ----------------------------------------
SELECT
    ProductName,
    Stock
FROM Products
WHERE Stock < 20
ORDER BY Stock DESC;
GO

-- ----------------------------------------
-- Sorgu 2: Hangi müşteri hangi tarihte sipariş vermiş?
--          (Müşteri Adı, Şehir, Sipariş Tarihi, Toplam Tutar)
-- ----------------------------------------
SELECT
    c.FullName    AS MusteriAdi,
    c.City        AS Sehir,
    o.OrderDate   AS SiparisTarihi,
    o.TotalAmount AS ToplamTutar
FROM Orders o
INNER JOIN Customers c ON o.CustomerID = c.CustomerID;
GO

-- ----------------------------------------
-- Sorgu 3: "Ahmet Yilmaz" adlı müşterinin aldığı ürünlerin
--          ismi, fiyatı ve kategorisi (zincirleme JOIN)
-- ----------------------------------------
SELECT
    p.ProductName    AS UrunAdi,
    p.Price          AS Fiyat,
    cat.CategoryName AS Kategori
FROM Customers c
INNER JOIN Orders       o   ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od  ON o.OrderID    = od.OrderID
INNER JOIN Products     p   ON od.ProductID = p.ProductID
INNER JOIN Categories   cat ON p.CategoryID = cat.CategoryID
WHERE c.FullName = 'Ahmet Yilmaz';
GO

-- ----------------------------------------
-- Sorgu 4: Her kategorideki toplam ürün sayısı
-- ----------------------------------------
SELECT
    cat.CategoryName   AS Kategori,
    COUNT(p.ProductID) AS ToplamUrun
FROM Categories cat
LEFT JOIN Products p ON cat.CategoryID = p.CategoryID
GROUP BY cat.CategoryName
ORDER BY ToplamUrun DESC;
GO

-- ----------------------------------------
-- Sorgu 5: Her müşterinin toplam cirosu
--          (en çok harcayandan en aza)
-- ----------------------------------------
SELECT
    c.FullName         AS MusteriAdi,
    SUM(o.TotalAmount) AS ToplamCiro
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.FullName
ORDER BY ToplamCiro DESC;
GO

-- ----------------------------------------
-- Sorgu 6: Siparişlerin üzerinden kaç gün geçti?
-- ----------------------------------------
SELECT
    o.OrderID,
    c.FullName                            AS MusteriAdi,
    o.OrderDate                           AS SiparisTarihi,
    DATEDIFF(DAY, o.OrderDate, GETDATE()) AS GecilenGun
FROM Orders o
INNER JOIN Customers c ON o.CustomerID = c.CustomerID
ORDER BY GecilenGun DESC;
GO


-- ============================================================
-- BÖLÜM 4: İLERİ SEVİYE VERİ TABANI NESNELERİ
-- ============================================================

-- ----------------------------------------
-- 1. VIEW Oluşturma: vw_SiparisOzet
-- ----------------------------------------
CREATE VIEW vw_SiparisOzet AS
SELECT
    c.FullName    AS MusteriAdi,
    o.OrderDate   AS SiparisTarihi,
    p.ProductName AS UrunAdi,
    od.Quantity   AS Adet
FROM Customers c
INNER JOIN Orders       o   ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od  ON o.OrderID    = od.OrderID
INNER JOIN Products     p   ON od.ProductID = p.ProductID;
GO

-- VIEW Kullanım Örneği:
-- SELECT * FROM vw_SiparisOzet;

-- ----------------------------------------
-- 2. Yedekleme (Backup)
-- ----------------------------------------
BACKUP DATABASE NovaStoreDB
TO DISK = 'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\Backup\NovaStoreDB.bak'
WITH FORMAT,
     NAME = 'NovaStoreDB - Tam Yedek';
GO


-- ============================================================
-- DOSYA SONU
-- ============================================================
