# 01 — Tivoq Teknik Mimari Planı

> Durum: Faz 1 · Son güncelleme: 2026-12-03

## 1. Mimari özet

```
┌──────────────────────┐        HTTPS / JSON (REST, /api/v1)        ┌───────────────────────────────────────────┐
│  Flutter (Android/iOS)│ ───────────────────────────────────────▶  │  Spring Boot 3.5 — Modüler Monolith        │
│  Riverpod · GoRouter  │                                           │                                           │
│  Dio · Design System  │ ◀───────────────────────────────────────  │  user · catalog · compatibility · merchant │
└──────────────────────┘     ProblemDetail (RFC 9457) hata gövdesi   │  pricing · productmatching · pcbuilder     │
                                                                   │  recommendation · watchlist · notification │
                                                                   │  admin · shared                            │
                                                                   └───────┬───────────────────────┬───────────┘
                                                                           │ JPA / Flyway          │ Spring Cache
                                                                     ┌─────▼──────┐          ┌─────▼─────┐
                                                                     │ PostgreSQL │          │   Redis   │
                                                                     │    17      │          │     7     │
                                                                     └────────────┘          └───────────┘
                         Spring Scheduler ──▶ merchant adapter'ları ──▶ pricing (fiyat kaydı + geçmiş)
```

**Temel karar:** Tek deploy edilen, modül sınırları derleme zamanında test edilen bir modüler monolith
(bkz. [ADR-0001](adr/0001-modular-monolith.md)). Mikroservis, Kafka/RabbitMQ yok; fiyat güncellemeleri
Spring Scheduler ile tetiklenir.

## 2. Katmanlar ve sorumluluklar

| Katman | Nerede | Sorumluluk | Kesin kural |
|---|---|---|---|
| Sunum (mobil) | `mobile/lib/features/*/presentation` | Ekranlar, widget'lar, kullanıcı etkileşimi | İş kuralı yok; uyumluluk/eşleştirme kararını **backend verir**, mobil yalnızca gösterir |
| Uygulama (mobil) | `features/*/application` | Riverpod notifier/provider'lar, ekran durumu | Dio'yu doğrudan çağırmaz, repository kullanır |
| Veri (mobil) | `features/*/data` | DTO'lar (freezed), API istemcileri, repository implementasyonu | |
| API (backend) | `<modül>/api` | Controller + istek/yanıt DTO'ları + validation | Controller'da iş mantığı yok |
| Uygulama (backend) | `<modül>/application` | Servisler, transaction sınırları, modülün dışa açık arayüzü | |
| Domain (backend) | `<modül>/domain` | Entity'ler, değer nesneleri, saf iş kuralları | Uyumluluk kuralları **JPA'dan bağımsız** saf Java |
| Altyapı (backend) | `<modül>/infrastructure` | Repository'ler, adapter'lar, harici entegrasyonlar | |

## 3. Modüller ve bağımlılık yönü

Paket adı `com.tivoq.<modül>`; Java paket adında tire kullanılamadığı için `product-matching` →
`productmatching`, `pc-builder` → `pcbuilder`.

```
                      shared (hata modeli, güvenlik, web altyapısı, ortak değer nesneleri)
                         ▲  (tüm modüller kullanabilir, shared hiçbir modüle bağımlı değildir)
                         │
   catalog ◀── compatibility (katalogdan teknik özellik "snapshot"ı okur; saf kural motoru)
      ▲  ▲
      │  └── productmatching ◀── merchant (mağaza teklifini katalog ürünüyle eşleştirir)
      │                 ▲
      └──── pricing ────┘  (eşleşmiş teklif → fiyat kaydı + geçmiş)
               ▲
   pcbuilder ──┼──▶ compatibility, catalog
   recommendation ─▶ catalog, pricing, compatibility (her öneri compatibility'den geçer)
   watchlist ─▶ catalog, pricing ── (fiyat düşüş olayı) ──▶ notification
   admin ─▶ catalog, merchant, productmatching, pricing (yalnızca modüllerin public servisleri)
   user  (kimlik, roller; diğer modüller yalnızca kullanıcı id'si tutar)
```

Kurallar:
- Bir modül başka modülün **yalnızca kök paketindeki** public tiplerini kullanabilir (`internal`, `domain`,
  `infrastructure` alt paketleri modül dışına kapalı). Bu, `ModularityTests` (Spring Modulith) ile her
  build'de doğrulanır.
- Döngüsel bağımlılık yasaktır (Modulith testi kırılır).
- Modüller arası "sonradan olan" etkiler (ör. fiyat düştü → bildirim) **Spring application event** ile
  yapılır; böylece `notification` ileride ayrı servise taşınabilir.
- Her modül kendi tablolarının sahibidir; başka modülün tablosuna JPA ilişkisi kurulmaz, **id ile**
  referans verilir (ileride servis ayrıştırmayı mümkün kılar).

## 4. Dört kritik kalite ekseni ve mimarideki karşılığı

| Eksen | Mimari karşılık |
|---|---|
| **Katalog doğruluğu** | Uyumluluk-kritik özellikler tip güvenli tablolarda (JSONB değil); her özellik setinde `source`, `verified_at`, `verified_by`; eksik alan `NULL` kalır, varsayılan değer uydurulmaz ([ADR-0002](adr/0002-specification-storage.md)) |
| **Uyumluluk güvenilirliği** | Bağımsız, saf Java kural motoru; her kural tek sorumluluk; eksik veri = `UNKNOWN`; sonuçta kanıt (hangi alan, hangi değer) ([04](04-compatibility-engine.md)) |
| **Eşleştirme hassasiyeti** | GTIN → MPN → marka+model kodu → teknik özellik; varyant "ayırt edici" alanları (VRAM, kapasite, model son eki) çelişirse kesin red; düşük güven otomatik birleşmez, admin kuyruğuna düşer |
| **Fiyat güncelliği** | Her fiyat kaydında `observed_at` ve `source`; API yanıtında `lastCheckedAt` + `stale` bayrağı; cache TTL ≤ fiyat tazelik eşiği; eski fiyat "güncel" gösterilmez |

## 5. Çapraz kesen konular

- **Hata modeli:** Tüm hatalar `application/problem+json` (RFC 9457) — `type`, `title`, `status`, `detail`,
  `code` (makine okunur), `requestId`, gerekiyorsa `errors[]` (alan bazlı). 500'lerde iç detay sızdırılmaz.
- **İzlenebilirlik:** Her isteğe `X-Request-Id` (gelen başlık doğrulanır, yoksa üretilir), MDC'ye yazılır,
  yanıtta geri döner; mobil hata ekranında kullanıcıya gösterilebilir.
- **Loglama:** Geliştirmede okunur metin, `prod` profilinde yapılandırılmış JSON (Spring Boot ECS). Şifre,
  token, e-posta loglanmaz.
- **Güvenlik:** Stateless; JWT (HS256, `spring-boot-starter-oauth2-resource-server` — ek JWT kütüphanesi
  yok); BCrypt/Argon2 için `DelegatingPasswordEncoder`; CORS izin listesi konfigürasyondan; katalog/fiyat
  okuma uçları anonim, build kaydetme/watchlist kimlik ister; admin uçları `ROLE_ADMIN`.
- **Rate limiting:** Faz 5'te (kimlik doğrulamalı uçlar açıldığında) Redis tabanlı token bucket
  — şimdilik eklenmedi, checklist'te.
- **Cache:** Redis + Spring Cache; cache bazında TTL (`tivoq.cache.ttl.*`). Fiyat cache'i kısa TTL ve
  yanıtta her zaman gözlem zamanı.
- **Sayfalama:** Liste uçları `page`, `size` (maks. 100), `sort`; yanıt `PageResponse<T>` (Faz 2).
- **Zaman:** Tüm zamanlar UTC `timestamptz`/`Instant`; para `numeric(12,2)` + `currency` (ISO 4217),
  `BigDecimal`; asla `double`.
- **Locale tuzağı:** Sunucu varsayılan locale'i `tr_TR`. Normalizasyonda `toLowerCase()` yerine
  **her zaman** `toLowerCase(Locale.ROOT)` kullanılır (Türkçe "I/ı" problemi eşleştirmeyi bozar).

## 6. Varsayımlar (belirsiz noktalar için verilen kararlar)

1. Java **21 LTS** kullanılır (17+ şartını karşılar, makinede mevcut JDK 21, Boot 3.5 ile tam uyumlu).
2. Spring Boot **3.5.x** (3.x serisinin en güncel ve desteklenen hattı). Boot 4.x mevcut, fakat istenen
   3.x olduğu için bilinçli olarak 3.5'te kalındı; geçiş ayrı bir karar olacak.
3. Para birimi MVP'de yalnızca **TRY**; şema çoklu para birimine hazır.
4. Arayüz dili MVP'de **Türkçe**; metinler ileride `l10n`'a taşınacak şekilde merkezi tutulur.
5. Kimlik doğrulama e-posta + şifre ile başlar; sosyal giriş sonraki fazlarda.
6. Ürün görselleri harici URL olarak tutulur (mağaza/üretici); kendi CDN'imiz sonraki iş.
7. Monorepo: `backend/`, `mobile/`, `docs/`, kökte `docker-compose.yml`.
