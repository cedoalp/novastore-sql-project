# NovaStore E-Ticaret Veri Yonetim Sistemi

Veri Tabani ve SQL dersi kapsaminda gelistirilmis e-ticaret veri yonetim sistemi projesi.

## Proje Hakkinda

NovaStore, urunlerin kategorilere gore yonetildigi, musterilerin siparis verebilecegi ve siparis detaylarinin takip edilebildigi bir e-ticaret veri tabani sistemidir.

## Kullanilan Teknolojiler

- Microsoft SQL Server 2019 (MSSQL17 Express)
- T-SQL
- SQL Server Management Studio (SSMS)

## Veri Tabani Yapisi

| Tablo | Aciklama |
|-------|----------|
| Categories | Urun kategorileri |
| Customers | Musteri bilgileri |
| Products | Urun bilgileri |
| Orders | Siparis kayitlari |
| OrderDetails | Siparis detaylari (ara tablo) |

## Proje Icerigi

- **DDL** — Veri tabani ve tablo olusturma (CREATE TABLE, PRIMARY KEY, FOREIGN KEY)
- **DML** — Ornek veri girisi (INSERT, UPDATE)
- **DQL** — 6 adet analiz sorgusu (SELECT, JOIN, GROUP BY, DATEDIFF)
- **VIEW** — `vw_SiparisOzet` sanal tablosu
- **BACKUP** — Veri tabani yedekleme

## Sorgular

1. Stok miktari 20'den az olan urunler
2. Musteri siparis raporu (INNER JOIN)
3. Musteri bazli urun detayi (5 tablo zincirleme JOIN)
4. Kategori bazli urun sayisi (GROUP BY + COUNT)
5. Musteri ciro analizi (SUM + GROUP BY)
6. Siparis gecen gun analizi (DATEDIFF)

## Nasil Calistirilir

1. SQL Server Management Studio'yu ac
2. `AdSoyad_NovaStore_Proje.sql` dosyasini ac
3. Tum kodu sec (Ctrl+A) ve calistir (F5)

## Dosyalar

| Dosya | Aciklama |
|-------|----------|
| `AdSoyad_NovaStore_Proje.sql` | Tum SQL kodlari |
| `AdSoyad_NovaStore_Proje.docx` | Proje raporu (kodlar + ekran goruntuleri) |
