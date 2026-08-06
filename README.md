# Yemek Tarifi Sitesi

ASP.NET Web Forms ve SQL Server ile geliştirilmiş, kullanıcı ve yönetici taraflarını içeren kapsamlı bir yemek tarifi platformu.

## Özellikler

- Kategorilere göre yemek tariflerini listeleme
- Tarif detayları ve kullanıcı yorumları
- Kullanıcı kaydı, girişi ve e-posta doğrulama
- Kullanıcıların tarif önerebilmesi
- Günün yemeği bölümü
- Profil ve mesaj yönetimi
- Kategori, tarif, yorum ve kullanıcı yönetimi için admin ekranları
- Hakkımızda ve iletişim sayfaları

## Kullanılan Teknolojiler

- ASP.NET Web Forms
- .NET Framework 4.7.2
- C#
- ADO.NET
- SQL Server
- HTML ve CSS

## Proje Yapısı

```text
WebApplication1/
├── *.aspx / *.aspx.cs       Kullanıcı ve yönetici sayfaları
├── Kullanici.Master         Kullanıcı arayüzü ana şablonu
├── AdminMaster.Master       Yönetim paneli ana şablonu
├── SqlBaglanti.cs           Merkezi veritabanı bağlantısı
├── Web.config               Uygulama yapılandırması
└── Images/                  Görsel varlıklar
```

## Kurulum

1. Visual Studio'da `WebApplication1.slnx` dosyasını açın.
2. SQL Server üzerinde uygulamanın ihtiyaç duyduğu veritabanını oluşturun.
3. Yerel bağlantı dizenizi gerçek bilgi içermeyen, Git tarafından izlenmeyen bir dönüşüm dosyasında veya sunucu ortamında tanımlayın.
4. E-posta doğrulama özelliği için SMTP adresi ve uygulama parolasını ortam değişkenlerinden sağlayın.
5. NuGet paketlerini geri yükleyin ve projeyi IIS Express ile çalıştırın.

Önerilen ortam değişkenleri:

```text
YEMEKTARIFI_SMTP_EMAIL
YEMEKTARIFI_SMTP_PASSWORD
```

## Güvenlik

- SQL Server ve SMTP parolalarını `Web.config` veya C# dosyalarına yazmayın.
- GitHub'a gönderilmiş gerçek parolaları iptal edip yenileyin.
- Kullanıcı parolalarını düz metin olarak saklamayın; güçlü bir parola özetleme algoritması kullanın.
- Üretimde ayrıntılı hata mesajlarını kullanıcıya göstermeyin.

## Geliştirme Notu

Bu proje eğitim ve portföy amacıyla hazırlanmıştır. Üretim kullanımı için parametreli sorguların tüm veri erişiminde uygulanması, yetkilendirme kontrollerinin merkezileştirilmesi, CSRF koruması ve otomatik testlerin eklenmesi önerilir.

