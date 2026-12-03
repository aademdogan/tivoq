# 03 — İlk Veritabanı ERD Taslağı

> Taslaktır. Tablolar ait oldukları fazın Flyway migration'ıyla oluşturulur (Faz 1'de yalnızca
> extension'lar). Modül sahipliği parantez içinde.

## Tasarım ilkeleri

1. **Ürün ≠ mağaza teklifi ≠ fiyat.** `products` (katalog) → `merchant_offers` (bir mağazadaki listeleme)
   → `price_observations` (zaman serisi). Güncel fiyat, son gözlemden türetilen `offer_current_prices`'ta.
2. **Uyumluluk-kritik özellikler tip güvenli tablolarda.** Kategori başına bir `*_specs` tablosu
   (1:1, PK = product_id). Ekranda gösterilen ama kural motorunun kullanmadığı özellikler
   `products.extra_specs JSONB`'de. ([ADR-0002](adr/0002-specification-storage.md))
3. **Eksik = NULL.** Spec kolonları nullable; "bilinmiyor" ile "yok" ayrımı korunur
   (ör. `integrated_graphics` NULL = bilinmiyor, `false` = yok).
4. **Provenans.** Spec ve fiyat kayıtlarında `source`, `observed_at`/`verified_at`, (spec için) `verified_by`.
5. **Çok değerli ilişkiler ayrı tablo**: desteklenen soketler, form factor'ler, güç konektörleri, M.2 slotları.

## ERD (Mermaid)

```mermaid
erDiagram
    users ||--o{ builds : owns
    users ||--o{ watchlist_items : tracks

    product_categories ||--o{ products : classifies
    product_brands ||--o{ products : makes
    products ||--o| cpu_specs : has
    products ||--o| motherboard_specs : has
    products ||--o| memory_specs : has
    products ||--o| gpu_specs : has
    products ||--o| psu_specs : has
    products ||--o| case_specs : has
    products ||--o| cooler_specs : has
    products ||--o| storage_specs : has
    products ||--o{ product_identifiers : "GTIN/MPN/SKU"

    motherboard_specs ||--o{ motherboard_cpu_support : "CPU destek listesi (min BIOS)"
    case_specs ||--o{ case_radiator_mounts : supports
    psu_specs ||--o{ psu_connectors : provides
    gpu_specs ||--o{ gpu_power_connectors : requires

    merchants ||--o{ merchant_offers : lists
    merchants ||--o{ merchant_sync_runs : "senkron geçmişi"
    merchant_offers ||--o{ price_observations : "fiyat geçmişi"
    merchant_offers ||--o| offer_current_prices : "güncel fiyat"
    merchant_offers ||--o{ product_matches : "eşleştirme kararları"
    products ||--o{ product_matches : "aday/kesin eşleşme"

    builds ||--o{ build_items : contains
    products ||--o{ build_items : "seçilen parça"
    watchlist_items ||--o| price_alerts : "hedef fiyat"
    users ||--o{ notifications : receives

    products {
        uuid id PK
        uuid category_id FK
        uuid brand_id FK
        text model "üretici model adı"
        text variant "ör. 'Super', '16GB', 'OC'"
        text slug UK
        text image_url
        text status "DRAFT|ACTIVE|DISCONTINUED"
        jsonb extra_specs "gösterim amaçlı"
        timestamptz created_at
        timestamptz updated_at
        bigint version "optimistic lock"
    }
    product_identifiers {
        uuid id PK
        uuid product_id FK
        text type "GTIN|MPN|SKU"
        text value "normalize edilmiş"
        text source
    }
    cpu_specs {
        uuid product_id PK
        text socket "AM5, LGA1700..."
        text generation
        smallint cores
        smallint threads
        smallint tdp_w
        smallint max_power_w
        boolean integrated_graphics
        text[] memory_types "DDR4, DDR5"
        smallint max_memory_gb
        smallint pcie_generation
        text spec_source
        timestamptz verified_at
        text verified_by
    }
    motherboard_specs {
        uuid product_id PK
        text socket
        text chipset
        text form_factor "ATX|MATX|MITX|EATX"
        text memory_type
        smallint memory_slots
        smallint max_memory_gb
        integer max_memory_speed_mts
        boolean ecc_support
        smallint sata_ports
        text spec_source
        timestamptz verified_at
    }
    motherboard_cpu_support {
        uuid motherboard_id FK
        uuid cpu_id FK
        text min_bios_version
        text source "üretici CPU destek listesi"
    }
    memory_specs {
        uuid product_id PK
        text memory_type
        smallint module_count
        smallint module_capacity_gb
        integer speed_mts
        smallint cas_latency
        text form_factor "DIMM|SODIMM"
        boolean ecc
    }
    gpu_specs {
        uuid product_id PK
        text gpu_chip "RTX 4070 SUPER"
        smallint vram_gb
        smallint length_mm
        numeric slot_width "2.5"
        smallint board_power_w
        smallint recommended_psu_w
        smallint pcie_generation
    }
    psu_specs {
        uuid product_id PK
        smallint wattage
        text efficiency_rating
        text form_factor "ATX|SFX|SFX-L"
        text atx_version "3.0, 3.1"
        smallint length_mm
    }
    case_specs {
        uuid product_id PK
        smallint max_gpu_length_mm
        smallint max_cooler_height_mm
        smallint max_psu_length_mm
        text[] motherboard_form_factors "ATX, MICRO_ATX, ..."
        text[] psu_form_factors
        smallint expansion_slots
    }
    cooler_specs {
        uuid product_id PK
        text cooler_type "AIR|AIO"
        text[] sockets "AM5, LGA1700"
        smallint height_mm
        smallint radiator_size_mm
        smallint rated_tdp_w
    }
    storage_specs {
        uuid product_id PK
        text form_factor "M2_2280|SATA_2_5|SATA_3_5"
        text interface "NVME|SATA"
        smallint pcie_generation
        integer capacity_gb
    }
    merchants {
        uuid id PK
        text code UK "amazon_tr, vatan..."
        text name
        text integration_type "OFFICIAL_API|AFFILIATE_API|FEED|MANUAL"
        boolean active
        text affiliate_disclosure
    }
    merchant_offers {
        uuid id PK
        uuid merchant_id FK
        text external_id "mağazadaki ürün id'si"
        text url
        text title "ham başlık"
        text seller_name
        text gtin
        text mpn
        jsonb raw_attributes
        uuid matched_product_id "yalnızca kesin/onaylı eşleşmede dolu"
        timestamptz first_seen_at
        timestamptz last_seen_at
    }
    price_observations {
        bigint id PK
        uuid offer_id FK
        numeric price
        numeric list_price "eski fiyat"
        char currency
        text stock_status "IN_STOCK|OUT_OF_STOCK|LIMITED|UNKNOWN"
        numeric shipping_cost
        text source
        timestamptz observed_at
    }
    offer_current_prices {
        uuid offer_id PK
        numeric price
        char currency
        text stock_status
        timestamptz observed_at
    }
    product_matches {
        uuid id PK
        uuid offer_id FK
        uuid product_id FK
        text method "GTIN|MPN|MODEL_CODE|SPECS|NAME"
        text confidence "EXACT|HIGH|MEDIUM|LOW|UNMATCHED"
        numeric score
        text decision "AUTO_ACCEPTED|PENDING_REVIEW|ADMIN_ACCEPTED|REJECTED"
        jsonb evidence
        text decided_by
        timestamptz decided_at
    }
    builds {
        uuid id PK
        uuid user_id FK
        text name
        text share_token UK "ileride paylaşım"
        timestamptz created_at
        timestamptz updated_at
        bigint version
    }
    build_items {
        uuid id PK
        uuid build_id FK
        text slot "CPU|MOTHERBOARD|MEMORY|GPU|STORAGE|PSU|CASE|COOLER|FAN"
        uuid product_id FK
        smallint quantity
    }
    watchlist_items {
        uuid id PK
        uuid user_id FK
        uuid product_id FK
        timestamptz created_at
    }
    price_alerts {
        uuid id PK
        uuid watchlist_item_id FK
        numeric target_price
        char currency
        boolean active
        timestamptz last_triggered_at
    }
```

## İstenen tablo listesiyle eşleme

| İstenen | Karşılık | Not |
|---|---|---|
| users | `users` | |
| products, product_categories, product_brands | aynı | |
| product_specifications | `*_specs` tabloları + `products.extra_specs` | Kritik alanlar tip güvenli |
| merchants, merchant_products | `merchants`, `merchant_offers` | "offer" = mağazadaki listeleme |
| product_prices, price_history | `offer_current_prices`, `price_observations` | Geçmiş append-only |
| product_matchings | `product_matches` | Karar + kanıt + denetim |
| compatibility_rules | **tablo yok (kod)** + ileride `compatibility_rule_overrides` | Kurallar test edilen kod; veri olarak yalnızca eşik/ayar ([04](04-compatibility-engine.md)) |
| builds, build_items | aynı | |
| watchlists, price_alerts | `watchlist_items`, `price_alerts` | |
| notifications | `notifications` | |

## Planlanan indeksler

- `products(category_id, status)`, `products(brand_id)`, `products USING gin (lower(model) gin_trgm_ops)` (arama)
- `product_identifiers(type, value)` UNIQUE — GTIN/MPN tekilliği
- `cpu_specs(socket)`, `motherboard_specs(socket, form_factor, memory_type)` — builder filtreleri
- `merchant_offers(merchant_id, external_id)` UNIQUE, `merchant_offers(matched_product_id)`, `(gtin)`, `(mpn)`
- `price_observations(offer_id, observed_at DESC)` — geçmiş grafiği; büyüyünce aylık partition
- `product_matches(decision) WHERE decision = 'PENDING_REVIEW'` — admin kuyruğu (partial index)
- `price_alerts(active) WHERE active` — alarm taraması

## Faz 2 uygulama notları (2026-12-03)

Şema `V2__catalog_core.sql` ile uygulandı. Plandan sapmalar:

- **Diziler (`text[]`)**: CPU bellek türleri, kasa anakart/PSU form faktörleri ve soğutucu soketleri ayrı
  alt tablolar yerine CHECK kısıtlı `text[]` kolonlarda tutulur (`case_form_factor_support`,
  `cooler_socket_support` tabloları oluşturulmadı). Değerler sabit küçük kümelerdir, sorgular `= ANY(...)`
  ile yapılır. Boş dizi ile NULL ayrımı: NULL = bilinmiyor; uygulama boş diziyi de "bilinmiyor" gösterir.
- **Ertelendi**: `motherboard_m2_slots` ve `motherboard_pcie_slots` ayrıntı tabloları. Faz 2'de anakartta
  yalnızca sayılar (`m2_slots`, `pcie_x16_slots`, `sata_ports`) var. M.2 nesli/şerit paylaşımı kuralları
  (Faz 3) bu tabloları gerektirdiğinde ayrı migration ile eklenecek.
- Kategori referans tablosu `product_categories` gerçek referans verisidir (demo değil); `ProductCategory`
  enum'u ile eşitliği entegrasyon testinde doğrulanır.
