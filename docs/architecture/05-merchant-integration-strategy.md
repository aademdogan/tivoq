# 05 — Mağaza Entegrasyon Stratejisi

## İlkeler (değiştirilemez)

1. Öncelik: **Resmi API → Affiliate API / ürün feed'i → mağazanın yazılı izin verdiği entegrasyon →
   hukuki ve teknik olarak izinli diğer yöntemler.**
2. CAPTCHA, bot koruması, rate limit, giriş duvarı veya `robots.txt` kısıtı **aşılmaz**. Mağazanın
   kullanım koşulları otomatik toplamayı yasaklıyorsa o mağaza için scraping yapılmaz.
3. Gerçek veri alınamayan mağaza uygulamada **"entegre"** gösterilmez. Sahte fiyat/stok üretilmez.
4. Her fiyat kaydı `source` (ör. `amazon_paapi`, `vatan_feed`) ve `observed_at` taşır.
5. Affiliate bağlantıları kullanıcıya açıkça bildirilir (ürün sayfasında "Bu bağlantı üzerinden yapılan
   alışverişlerden Tivoq komisyon alabilir").

## Mağaza bazında durum

> **Önemli:** Aşağıdaki tablo mevcut bilgimize dayanan **başlangıç değerlendirmesidir**; Faz 4'ün ilk
> işi her mağaza için resmi kaynaklardan (geliştirici portalı, affiliate programı sözleşmesi, kullanım
> koşulları) doğrulama yapıp bu tabloyu "Doğrulandı" sütunuyla güncellemektir. Doğrulanmamış hiçbir
> satır kesin bilgi değildir.

| Mağaza | Bilinen kanal | Karşılaştırma için uygunluk | Önerilen yol | Doğrulandı |
|---|---|---|---|---|
| Amazon Türkiye | Amazon Ortaklık Programı + Product Advertising API (ürün, fiyat, stok, görsel) | Uygun; affiliate hesabı ve satış koşulları gerekir; API'nin güncel sürümü/yerine gelen API kontrol edilmeli | **Faz 4 adayı** — `AmazonAdapter` | ☐ |
| Trendyol | Satıcı (Partner) API'si — yalnızca satıcının kendi ürünleri | Satıcı API'si karşılaştırma için uygun değil | Affiliate/influencer programı veya feed anlaşması araştırılacak | ☐ |
| Hepsiburada | Satıcı (Merchant) API'si — yalnızca satıcıya ait | Aynı şekilde uygun değil | Affiliate programı / feed anlaşması araştırılacak | ☐ |
| n11 | Satıcı API'si | Uygun değil | Affiliate / feed araştırılacak | ☐ |
| Pazarama | Satıcı entegrasyon API'si | Uygun değil | Affiliate / feed araştırılacak | ☐ |
| Vatan Bilgisayar | Bilinen açık API yok | — | **Ürün feed'i (XML) iş birliği talebi** | ☐ |
| Teknosa | Bilinen açık API yok | — | Feed iş birliği / affiliate ağı | ☐ |
| İncehesap | Bilinen açık API yok | — | Feed iş birliği | ☐ |
| İtopya | Bilinen açık API yok | — | Feed iş birliği | ☐ |
| Sinerji | Bilinen açık API yok | — | Feed iş birliği | ☐ |
| Gaming.Gen.TR | Bilinen açık API yok | — | Feed iş birliği | ☐ |

**Gerçekçi değerlendirme:** Türkiye'de fiyat karşılaştırma siteleri büyük ölçüde mağazaların sağladığı
XML/CSV ürün feed'leriyle (çoğu mağazanın Google Merchant için zaten ürettiği formatlar) çalışır.
Bu nedenle teknik altyapının merkezi **genel amaçlı, yapılandırılabilir bir feed adapter'ı** olmalıdır;
mağaza başına özel kod yalnızca API'si olan mağazalar (Amazon) için yazılır. Feed erişimi iş geliştirme
(yazılı izin) gerektirir — bu, mühendislik dışında bir **ürün riski**dir ve yol haritasında ayrıca izlenir.

## Adapter mimarisi

```java
public interface MerchantAdapter {
    String merchantCode();                       // "amazon_tr", "vatan"
    IntegrationType type();                      // OFFICIAL_API | AFFILIATE_API | FEED | MANUAL
    SyncResult fetchOffers(SyncContext ctx);     // sayfalı/parçalı; ham MerchantOfferData döner
}
```

- `AmazonAdapter` — resmi API istemcisi (imzalı istekler, kota yönetimi).
- `GenericFeedAdapter` — URL + format (Google Merchant XML / CSV) + alan eşleme konfigürasyonu
  (`merchants.feed_config JSONB`). Vatan, İtopya vb. feed verdiğinde **kod değil konfigürasyon** eklenir.
- `ManualImportAdapter` — admin panelinden CSV yükleme (kaynak = `manual:<admin>`), test/geçiş için.
- Her adapter yalnızca **ham teklif** üretir; eşleştirme `productmatching`, fiyat kaydı `pricing`
  modülündedir. Adapter hiçbir zaman katalog ürünü oluşturmaz/eşleştirmez.

## Senkronizasyon

- Spring `@Scheduled` + mağaza başına aralık (`merchants.sync_interval`); çoklu instance'ta çakışmayı
  önlemek için Redis tabanlı kilit (ShedLock, gerekirse).
- Her çalışma `merchant_sync_runs` tablosuna (başlangıç, bitiş, okunan/eşleşen/hatalı kayıt) yazılır;
  admin panelinde izlenir.
- Tazelik: varsayılan eşik 24 saat (mağaza bazında ayarlanır). Eşiği aşan fiyat API'de `stale: true`
  ile döner ve "en düşük fiyat" hesaplamasına varsayılan olarak **dahil edilmez**.
- Stokta olmayan teklif listede görünür ama "en düşük fiyat" adayı değildir; pazaryeri satıcısı
  (`seller_name`) her zaman gösterilir.

## Faz 4 için hedef

1. Amazon TR (resmi API) — kimlik bilgileri temin edilirse.
2. `GenericFeedAdapter` + feed veren ilk 2–3 mağaza.
3. `ManualImportAdapter` (her durumda, admin akışları ve test için).

Gerçek veri temin edilemezse adapter altyapısı tamamlanır, uygulamada ilgili mağaza gösterilmez ve
bu durum raporda açıkça belirtilir.
