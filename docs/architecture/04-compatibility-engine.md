# 04 — Compatibility Engine Tasarımı

## Hedefler

1. **Güvenilirlik > kapsam.** Doğrulayamadığını "uyumlu" demez. Eksik veri → `UNKNOWN`.
2. **Bağımsızlık.** Saf Java; Spring, JPA, HTTP bilmez. Builder, öneri motoru, admin ve API aynı motoru çağırır.
3. **Açıklanabilirlik.** Her sonuç: hangi kural, hangi parçalar, hangi teknik veri, hangi değerler.
4. **Genişletilebilirlik.** Yeni kontrol = yeni `CompatibilityRule` sınıfı + testleri; mevcut kod değişmez.

## Akış

```
BuildRequest (ürün id'leri, slot'lar)
   │
   ▼
SpecSnapshotLoader (catalog modülü)  ──▶  BuildSnapshot  (değişmez, tip güvenli; eksik alan = Optional.empty)
   │
   ▼
CompatibilityEngine
   ├─ for each rule in RuleRegistry:
   │     if rule.appliesTo(snapshot)  →  rule.evaluate(snapshot) : List<CheckResult>
   │     (kural, gerekli parçalardan biri seçilmemişse çalışmaz; "eksik parça" ayrı bir bilgi mesajıdır)
   ▼
CompatibilityReport
   ├─ checks: List<CheckResult>
   ├─ overall: INCOMPATIBLE > UNKNOWN > WARNING > COMPATIBLE  (en kötü sonuç)
   └─ verified: overall == COMPATIBLE  (yalnızca bu durumda "doğrulandı" denir)
```

## Temel tipler (Faz 3'te uygulanacak)

```java
public enum CompatibilityStatus { COMPATIBLE, WARNING, UNKNOWN, INCOMPATIBLE }

public interface CompatibilityRule {
    RuleId id();                                   // ör. CPU_MOTHERBOARD_SOCKET
    CheckPair pair();                              // ör. CPU_MOTHERBOARD (UI gruplaması)
    boolean appliesTo(BuildSnapshot build);        // gerekli slotlar seçili mi?
    List<CheckResult> evaluate(BuildSnapshot build);
}

public record CheckResult(
    RuleId rule, CheckPair pair, CompatibilityStatus status,
    String messageCode, Map<String, Object> messageArgs,   // i18n: mesaj metni istemcide değil sunucuda çözülür
    List<Evidence> evidence,                                 // dayanılan veriler
    List<UUID> involvedProductIds) {}

public record Evidence(UUID productId, String field, Object value, String source) {}
```

- Kurallar **durumsuz** ve **saf fonksiyon**dur → parametreli unit testlerle tam kapsanır.
- Eşikler (PSU güç payı %, uyarı eşikleri) kodda sabit değil, `CompatibilityPolicy` değer nesnesinde
  (konfigürasyondan yüklenir, testte enjekte edilir).
- `appliesTo` false ise sonuç üretilmez; builder "henüz kontrol edilmedi" gösterir — bu, `COMPATIBLE`
  ile asla karıştırılmaz.

## Kural kataloğu (ilk sürüm)

| Rule ID | Çift | INCOMPATIBLE | WARNING | UNKNOWN |
|---|---|---|---|---|
| CPU_MB_SOCKET | CPU–Anakart | soketler farklı | — | iki sokette biri yok |
| CPU_MB_SUPPORT_LIST | CPU–Anakart | üreticinin destek listesinde CPU açıkça yok (liste "tam" işaretli) | CPU destekli ama `min_bios_version` var → "BIOS güncellemesi gerekebilir" | destek listesi verisi yok |
| MB_MEMORY_TYPE | Anakart–RAM | DDR nesli farklı; DIMM/SODIMM farklı | — | tip verisi yok |
| MB_MEMORY_CAPACITY | Anakart–RAM | toplam kapasite > anakart max; modül sayısı > slot | — | kapasite/slot verisi yok |
| MB_MEMORY_SPEED | Anakart–RAM | — | RAM hızı > anakart desteklenen max → düşük hızda çalışır | hız verisi yok |
| MB_MEMORY_ECC | Anakart–RAM | ECC registered + desteklemeyen kart | ECC UDIMM + destek belirsiz | |
| CPU_MEMORY_TYPE | CPU–RAM | CPU'nun desteklemediği DDR | — | veri yok |
| CASE_MB_FORM_FACTOR | Anakart–Kasa | form factor kasa listesinde yok | — | veri yok |
| CASE_GPU_LENGTH | GPU–Kasa | GPU uzunluğu > kasa max | boşluk < 10 mm (konfigüre edilebilir) | uzunluk verisi yok |
| CASE_GPU_SLOTS | GPU–Kasa | slot kalınlığı > kasa genişleme slotu | — | veri yok |
| COOLER_SOCKET | Soğutucu–CPU | soket destek listesinde yok | — | veri yok |
| CASE_COOLER_HEIGHT | Soğutucu–Kasa | hava soğutucu yüksekliği > kasa max | boşluk < 3 mm | veri yok |
| CASE_RADIATOR | Soğutucu–Kasa | AIO radyatör boyu için yuva yok | — | veri yok |
| COOLER_CAPACITY | Soğutucu–CPU | — | rated TDP < CPU max güç | veri yok |
| PSU_WATTAGE | PSU–Sistem | tahmini yük > PSU watt | yük > watt × (1 − güvenlik payı, varsayılan %30) **veya** GPU üreticisinin önerdiği PSU > watt | GPU/CPU güç verisi yok |
| PSU_GPU_CONNECTORS | PSU–GPU | gerekli konektör (12V-2x6 / 8-pin adedi) PSU'da yok | adaptör gerekir (ör. 12VHPWR ↔ 3×8-pin) | konektör verisi yok |
| CASE_PSU_FORM_FACTOR | PSU–Kasa | SFX kasaya ATX PSU; PSU uzunluğu > kasa max | — | veri yok |
| MB_M2_SLOTS | Depolama–Anakart | M.2 cihaz sayısı > slot; NVMe'yi desteklemeyen slot | PCIe nesli slot neslinden yüksek (düşük hız); slot paylaşımı SATA portunu kapatıyor | slot verisi yok |
| MB_SATA_PORTS | Depolama–Anakart | SATA cihaz > kullanılabilir port | — | veri yok |
| CPU_GRAPHICS_OUTPUT | CPU–GPU | — | GPU yok ve CPU'da iGPU yok → görüntü çıkışı olmaz | iGPU bilgisi yok |

**Güç tahmini:** `CPU max_power_w (yoksa TDP×1.35 → WARNING ile)` + `GPU board_power_w` + sabit
taban (anakart, RAM, depolama, fanlar için parça başına tablolardan) → kanıt listesinde her bileşen görünür.

## Neden kurallar veritabanında değil?

`compatibility_rules` tablosuyla kuralları veri olarak tutmak (ör. JSON koşulları) esneklik gibi
görünür; ancak (1) test edilemez hale gelir, (2) bir admin hatası tüm sistemi "uyumlu" diyecek hale
getirebilir, (3) fiziksel kurallar sık değişmez. Bu yüzden **kurallar kod**, **eşikler konfigürasyon**,
**ürün destek listeleri veri** (`motherboard_cpu_support`, `cooler_socket_support` ...). İleride
yalnızca belirli bir kural+ürün çifti için manuel istisna gerekirse `compatibility_rule_overrides`
tablosu (gerekçe + onaylayan + tarih) eklenir.

## Test stratejisi

- Her kural için: uyumlu, uyumsuz, sınır değer (eşit), eksik veri (her bir alan ayrı ayrı) senaryoları.
- `RealWorldBuildsTest`: gerçek ürün kombinasyonlarını temsil eden fixture'lar (ör. Ryzen 7 7800X3D +
  B650 + DDR5-6000; i5-13400F + B760 DDR4; RTX 4090 + mini-ITX kasa) — fixture değerleri üretici veri
  sayfalarından alınır ve kaynak alanında belirtilir.
- Özellik tabanlı test (ileride, jqwik): "herhangi bir spec alanı silinirse sonuç COMPATIBLE olamaz".
- Öneri motoru testi: üretilen hiçbir sistemin raporunda `INCOMPATIBLE` olmamalı.
