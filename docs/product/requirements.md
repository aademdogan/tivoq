# Tivoq — Ürün Gereksinimleri (Özet)

## Vizyon
Türkiye'de bilgisayar toplayan kullanıcıların güvenle kullanabileceği; **teknik uyumluluğu doğrulayan**,
**mağaza fiyatlarını karşılaştıran** ve **bütçeye göre dengeli sistem öneren** platform. Uzun vadede
genel teknoloji ürünleri için fiyat keşfi ve karşılaştırma platformu.

## Üç temel değer
1. **Akıllı PC toplama** — seçilen parçalar teknik olarak uyumlu.
2. **Fiyat karşılaştırma** — aynı fiziksel ürünün mağazalardaki güncel fiyatları.
3. **Akıllı sistem önerisi** — bütçe + kullanım amacına göre, fiyat/performans dengeli.

## Değişmez ürün kuralları
- Teknik olarak uyumsuz sistem önerilmez. `INCOMPATIBLE` içeren sistem hazır öneri olamaz.
- Bilinmeyen teknik veri uyumlu kabul edilmez; kullanıcıya `UNKNOWN` olarak açıkça gösterilir.
- Farklı varyantlar (kapasite, VRAM, model son eki) aynı ürün olarak eşleştirilmez/birleştirilmez.
- Gerçek olmayan fiyat/stok gösterilmez; her fiyatın kontrol zamanı ve kaynağı görünür.
- Entegre edilmeyen mağaza entegre gibi gösterilmez.
- Stokta olmayan veya pazaryeri satıcısından gelen teklif açıkça belirtilir.

## Personalar
- **İlk kez toplayan oyuncu** — bütçesi belli, teknik bilgisi az; öneri ve net uyarılar ister.
- **Deneyimli kullanıcı** — parçayı kendisi seçer; hızlı filtre, doğru spec ve en ucuz mağaza ister.
- **Fırsat takipçisi** — belirli ürünü takip eder, hedef fiyata düşünce haber almak ister.

## MVP kapsamı
Faz 1–7 ([checklist](../roadmap/checklist.md)). Admin paneli backend tasarımında dikkate alınır,
arayüzü sonraki faz.

## Başarı ölçütleri (öneri)
- Uyumluluk motorunda yanlış "COMPATIBLE" oranı: 0 (bilinen vakalar test setinde)
- Otomatik eşleştirmede yanlış birleşme: 0 (EXACT/HIGH dışındakiler insan onayına gider)
- Gösterilen fiyatların %95'i tazelik eşiği içinde
