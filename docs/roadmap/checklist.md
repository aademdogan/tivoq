# Tivoq — Fazlara Ayrılmış Geliştirme Checklist'i

Durum işaretleri: `[x]` tamamlandı ve doğrulandı · `[~]` yazıldı, bu ortamda doğrulanamadı · `[ ]` yapılmadı

Her fazın "bitti" tanımı: kod derleniyor, testler geçiyor, çalışan bir özellik var, doküman güncel.

## Faz 1 — Proje Altyapısı
- [x] Monorepo yapısı, README, `.gitignore`, `.env.example`
- [x] Mimari dokümanlar (01–06) + ADR-0001, ADR-0002
- [x] Spring Boot 3.5 / Java 21 projesi, Maven wrapper
- [x] Modül paketleri (11 modül) + Spring Modulith sınır testi
- [x] Merkezi hata modeli (ProblemDetail + `code` + `requestId`), istisna hiyerarşisi
- [x] Request-Id filtresi + MDC, prod'da yapılandırılmış JSON log
- [x] Spring Security temeli: stateless, CORS izin listesi, JWT doğrulayıcı, parola encoder, 401/403 ProblemDetail
- [x] Redis cache yapılandırması (cache bazında TTL)
- [x] Flyway V1 (extension'lar: pg_trgm, citext)
- [x] OpenAPI / Swagger UI
- [x] `GET /api/v1/system/info` (istemci uyumluluk kontrolü)
- [x] Backend testleri — 35/35 geçti, atlanan yok (2026-12-03, `mvnw verify`)
- [x] Testcontainers entegrasyon testi (PostgreSQL + Redis + Flyway + OpenAPI)
- [x] Docker Compose (PostgreSQL 17, Redis 7.4, backend) + backend Dockerfile — container'da health UP, `/api/v1/system/info` 200, korumalı uç 401
- [x] Gerçek ortamda bulunan 2 hata düzeltildi: Hikari süre değerleri (`5s` → ms) ve Windows'ta ASCII olmayan Temp yolunda JDK AF_UNIX soketi (`jdk.net.unixdomain.tmpdir`)
- [x] Flutter projesi (Riverpod, GoRouter, Dio, secure storage) — Flutter 3.50.1, `flutter analyze`: 0 hata/uyarı
- [x] Flutter Design System (token'lar, açık/koyu tema, bileşenler) + merkezi marka varlıkları
- [x] Ana navigasyon (Keşfet / Topla / Öner / Takip / Profil) + sunucu bağlantı durumu
- [x] Flutter unit/widget testleri — 29 test geçti (2026-12-03)
- [ ] `package:flutter/material.dart` → `material_ui` geçişi (Flutter 3.47+ ile deprecated; şu an 31 bilgi notu, hata/uyarı yok)
- [x] Git deposu (`git init`) — ilk commit yapılmadı (git kimliği tanımlı değil)
- [ ] CI (GitHub Actions: backend `mvnw verify`, mobile `flutter analyze && flutter test`)
- [x] Redis cache value serializer kararı — hedef tipe özel `Jackson2JsonRedisSerializer` (default typing yok), TTL paylaşılan yapılandırmadan; Faz 2 entegrasyon testiyle doğrulandı

## Faz 2 — Ürün Kataloğu
- [x] Migration: categories, brands, products, product_identifiers, *_specs (+ alt tablolar), indeksler
- [x] Entity'ler, repository'ler; Hibernate `validate` + sorgular Testcontainers entegrasyon testiyle (`CatalogIntegrationTest`)
- [x] `PageResponse<T>`, sayfalama/sıralama/filtre standardı
- [x] `GET /api/v1/products` (kategori, marka, spec filtreleri, arama — pg_trgm)
- [x] `GET /api/v1/products/{id}` (spec'ler + provenans)
- [x] `GET /api/v1/categories`, `GET /api/v1/brands`
- [x] Katalog cache'i (ürün detayı, Redis, 30 dk)
- [x] **Demo seed verisi** — `demo` profilinde, `source = 'demo-seed'`, uygulamada "Demo veri" rozeti; fiyat yok
- [x] Flutter: katalog listesi, filtre, arama, ürün detay ekranı (freezed DTO'lar)
- [x] Spec kaynak alma süreci dokümanı → `docs/architecture/07-spec-sourcing.md`
- [x] `prod` + `demo` profilleri birlikte açılmaz (`DemoProfileGuard`)
- [ ] Demo seed değerlerinin üretici sayfalarıyla tek tek doğrulanması (şu an tümü "doğrulanmamış")
- [ ] Ertelendi → Faz 3: anakart M.2/PCIe yuva ayrıntı tabloları (şerit paylaşımı kuralları için)
- [x] Testler (2026-12-03): backend 61/61 (Testcontainers dahil), Flutter 42/42

## Faz 3 — Compatibility Engine
- [ ] Domain tipleri (Status, Rule, CheckResult, Evidence, Report, Policy)
- [ ] `BuildSnapshot` + catalog'dan snapshot yükleyici
- [ ] Kurallar: CPU–MB (soket, destek listesi, BIOS), MB–RAM (tip, kapasite, slot, hız, ECC), CPU–RAM,
      GPU–Kasa (uzunluk, slot), Soğutucu (soket, yükseklik, radyatör, kapasite), PSU (watt, konektör, form factor),
      MB–Kasa, Depolama–MB (M.2, NVMe/SATA, PCIe nesli, paylaşım, SATA port), iGPU/görüntü çıkışı
- [ ] Her kural için uyumlu / uyumsuz / sınır / eksik veri testleri
- [ ] Gerçek donanım kombinasyonu fixture testleri
- [ ] `POST /api/v1/compatibility/check`
- [ ] Flutter: StatusBadge ile sonuç gösterimi, kanıt detay sayfası

## Faz 4 — Fiyat Karşılaştırma
- [ ] Mağaza entegrasyon araştırması doğrulaması (05 dokümanındaki tablo)
- [ ] merchants, merchant_offers, price_observations, offer_current_prices, product_matches, merchant_sync_runs
- [ ] `MerchantAdapter` + `GenericFeedAdapter` + `ManualImportAdapter` (+ izin varsa `AmazonAdapter`)
- [ ] Product Matching: normalizasyon (Locale.ROOT), GTIN/MPN/model kodu/spec, varyant çelişki reddi, güven skoru
- [ ] Matching testleri (RTX 4070 ≠ 4070 SUPER, 1TB ≠ 2TB, 8GB ≠ 16GB VRAM, Türkçe karakter normalizasyonu)
- [ ] Scheduler + tazelik eşiği + `stale` bayrağı
- [ ] `GET /products/{id}/prices`, `GET /products/{id}/price-history`
- [ ] Affiliate yönlendirme + bilgilendirme
- [ ] Flutter: mağaza fiyat listesi, en düşük fiyat, fiyat geçmişi grafiği

## Faz 5 — PC Builder
- [ ] Kimlik doğrulama: kayıt/giriş, JWT üretimi, refresh token, rate limiting
- [ ] builds, build_items; `POST/GET/PUT /api/v1/builds`
- [ ] Her değişiklikte uyumluluk + toplam fiyat + en ucuz mağaza
- [ ] Flutter: builder ekranı (slot listesi, parça seçici, uyumluluk paneli, toplam fiyat çubuğu)

## Faz 6 — Akıllı Sistem Önerisi
- [ ] Kullanım profilleri (1080p/1440p/4K gaming, workstation, yazılım, video, ofis) ve bütçe dağılım kuralları
- [ ] Kural tabanlı aday üretimi + Compatibility Engine filtresi (INCOMPATIBLE asla dönmez)
- [ ] `POST /api/v1/recommendations`
- [ ] Flutter: öneri sihirbazı ve sonuç karşılaştırma

## Faz 7 — Takip ve Fiyat Alarmı
- [ ] watchlist_items, price_alerts, notifications
- [ ] `POST/GET /api/v1/watchlist`
- [ ] Fiyat düşüş olayı → notification modülü (FCM sonraki adım)
- [ ] Flutter: takip listesi, hedef fiyat

## Sonraki fazlar
- [ ] Admin paneli (ürün/spec düzenleme, eşleştirme kuyruğu, senkron izleme, eksik spec raporu)
- [ ] Build paylaşım bağlantısı
- [ ] FCM bildirimleri
