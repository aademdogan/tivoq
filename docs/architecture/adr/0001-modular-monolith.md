# ADR-0001 — Modüler monolith, Spring Modulith ile doğrulanan sınırlar

- Durum: Kabul edildi (2026-12-03)

## Bağlam
11 iş modülü var; ekip küçük, ürün erken aşamada, veri modeli henüz oturmadı. Mikroservis; dağıtık
transaction, ağ hataları ve operasyon yükü getirir.

## Seçenekler
1. **Klasik katmanlı monolith** (controller/service/repository paketleri) — hızlı başlar, modül sınırları erir.
2. **Çok modüllü Maven projesi** — sınırları derleyici zorlar; ama her modül için pom, build süresi ve
   sürtünme artar; erken aşamada sınırlar sık değişecek.
3. **Tek Maven modülü + paket bazlı modüller + Spring Modulith doğrulama testi** — sınırlar test ile
   zorlanır, refactoring ucuz kalır.
4. Mikroservis.

## Karar
Seçenek 3. `com.tivoq.<modül>` doğrudan alt paketleri modüldür; `internal/domain/infrastructure` alt
paketleri dışa kapalıdır. `ModularityTests` döngüleri ve kapalı paket erişimlerini build'de kırar.
Modüller arası tablo ilişkisi kurulmaz (id referansı), yan etkiler application event ile.

## Sonuçlar
+ Bir modül (ör. `pricing` + `merchant`) ileride ayrı servise çıkarılabilir.
− Sınırlar derleyici değil test ile korunur; testin CI'da zorunlu olması gerekir.
