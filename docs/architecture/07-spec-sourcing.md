# 07 — Teknik Özellik Kaynak Alma Süreci

Uyumluluk motorunun doğruluğu, katalogdaki teknik özelliklerin doğruluğundan fazla olamaz. Bu doküman,
bir spec değerinin kataloğa nasıl girdiğini ve "doğrulandı" sayılmasının koşullarını tanımlar.

## İlkeler

1. **Bilinmeyen = NULL.** Emin olunmayan değer girilmez; "muhtemelen", "çoğu modelde" gibi tahminler
   NULL kalır. Arayüz "Bilinmiyor" gösterir, uyumluluk motoru `UNKNOWN` üretir — asla `COMPATIBLE` değil.
2. **Kaynak zorunlu.** Her spec satırında `spec_source` NOT NULL'dır. Doğrulanmış kayıtta kaynak, üreticinin
   ürün/veri sayfası URL'si veya belge adı + sürümüdür (`manufacturer:https://...`).
3. **Varyant ayrımı.** Farklı varyantlar (ör. RTX 4070 / 4070 SUPER, 1 TB / 2 TB, DDR4 / DDR5 anakart
   sürümü) ayrı ürünlerdir; değerleri birbirinden kopyalanmaz.
4. **Doğrulama ayrı bir adımdır.** `verified_at` ve `verified_by` yalnızca ikinci bir kişi (veya giren kişi,
   kaynağı yeniden açarak) değerleri kaynağa karşı kontrol ettiğinde doldurulur. API `provenance.verified`
   alanını buna göre döner; uygulama "Özellikler doğrulandı / doğrulanmadı" rozetini gösterir.

## Kaynak önceliği

| Öncelik | Kaynak | Not |
|---|---|---|
| 1 | Üreticinin ürün sayfası / veri sayfası (PDF) | Tercih edilen; URL ve erişim tarihi kaydedilir |
| 2 | Üreticinin kılavuzu (manual), QVL / CPU destek listesi | Anakart CPU desteği ve min. BIOS için zorunlu kaynak |
| 3 | Yonga üreticisi (AMD/Intel/NVIDIA) referans değerleri | Yalnızca referans tasarım ürünleri için (ör. Founders Edition) |
| — | Mağaza sayfaları, forumlar, inceleme siteleri | **Kaynak olarak kabul edilmez.** Yalnızca şüphe uyandırırsa üreticiden kontrol tetikler |

Kaynak sitelerden otomatik veri çekme (scraping) bu süreçte kullanılmaz; erişim koruması aşılmaz.

## Akış

```
Üretici kaynağı bulunur
   → Admin paneli / içe aktarma: değerler girilir, spec_source = 'manufacturer:<url>'
   → Kritik alan boşsa NULL bırakılır (ör. PSU konektör adetleri belirsizse satır eklenmez)
   → Ürün DRAFT kalır
   → İkinci kontrol: değerler kaynağa karşı doğrulanır → verified_at / verified_by
   → Ürün ACTIVE yapılır
```

Faz 2'de admin paneli yok (Faz 7). Bu aşamada katalog yalnızca migration ile ve **demo seed** olarak
doldurulur.

## Kritik alanlar

Her kategoride uyumluluk kuralının girdisi olan alanlar sunucuda `critical` olarak işaretlenir
(`SpecPresenter`). Bilinmeyen kritik alanlar `missingCriticalSpecs` listesinde döner ve ürün detayında uyarı
olarak gösterilir. Örnekler: CPU soketi / TDP / desteklenen bellek; anakart soket / form faktörü / bellek türü
/ M.2 sayısı; GPU uzunluğu / güç konektörleri; PSU watt / konektörler; kasa maks. GPU uzunluğu / soğutucu
yüksekliği.

## Demo seed (`demo` profili)

`backend/src/main/resources/db/demo/R__demo_catalog.sql`:

- Yalnızca `SPRING_PROFILES_ACTIVE=dev,demo` ile yüklenir; `prod` profilinde Flyway bu klasörü görmez.
- `data_source = 'demo-seed'`, `spec_source = 'demo-seed: doğrulanmamış'`, `verified_at` NULL.
- Gerçek ürün adları ve yaygın bilinen değerler kullanıldı, ancak **üretici sayfasıyla tek tek
  doğrulanmadı**; bu yüzden hiçbiri "doğrulandı" değildir. Emin olunmayan alanlar (anakart maks. bellek,
  M.2/SATA sayısı, PSU konektör adetleri, AMD maks. bellek, soğutucu TDP değeri vb.) bilinçli olarak NULL'dır.
- GTIN girilmedi; MPN yalnızca bilinen parça numaraları için var.
- Fiyat, stok, mağaza verisi **yoktur**.
- Tekrarlanabilir migration'dır: dosya değişince demo kayıtları silinip yeniden yüklenir; kimlikler slug'dan
  (md5) türetildiği için değişmez.
