# ADR-0002 — Teknik özelliklerin saklanması: tip güvenli kategori tabloları + JSONB

- Durum: Kabul edildi (2026-12-03)

## Bağlam
Her kategorinin farklı teknik özellikleri var. Uyumluluk motoru bazı alanlara (soket, DDR tipi,
uzunluk, watt...) kesin ve sorgulanabilir şekilde ihtiyaç duyar; diğerleri (RGB, renk, garanti) yalnızca gösterim içindir.

## Seçenekler
1. **EAV** (`product_specifications(product_id, key, value)`) — esnek; tip güvenliği yok, sorgular
   karmaşık, "15" mi "15mm" mi belirsiz, eksik alan tespiti zor.
2. **Tümü JSONB** — esnek, hızlı başlangıç; şema/doğrulama veritabanı dışında kalır, uyumluluk kritik
   verisi kontrolsüz olur.
3. **Kategori başına tip güvenli tablo (kritik alanlar) + `extra_specs JSONB` (gösterim alanları)**.

## Karar
Seçenek 3. `cpu_specs`, `motherboard_specs`, `memory_specs`, `gpu_specs`, `psu_specs`, `case_specs`,
`cooler_specs`, `storage_specs` (1:1, PK = product_id) + çok değerli alanlar için alt tablolar.
CHECK kısıtları (ör. `length_mm > 0`), enum'lar için text + CHECK. Kolonlar nullable: NULL = bilinmiyor.
Her spec satırında provenans (`spec_source`, `verified_at`, `verified_by`).

## Sonuçlar
+ Uyumluluk verisi tip güvenli, indekslenebilir, eksik alanlar SQL ile raporlanabilir (admin "eksik özellik" ekranı).
− Yeni kategori = yeni migration + entity. Kritik olmayan kategoriler (klavye, mouse) yalnızca JSONB kullanır.
