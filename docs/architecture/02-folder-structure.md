# 02 — Klasör Yapısı

## Monorepo

```
tivoq/
├── backend/                 Spring Boot modüler monolith (Maven)
├── mobile/                  Flutter uygulaması (Android + iOS)
├── docs/
│   ├── product/             Ürün gereksinimleri
│   ├── architecture/        Mimari dokümanlar + adr/
│   └── roadmap/             Faz checklist'i
├── docker-compose.yml       PostgreSQL + Redis (+ opsiyonel backend)
├── .env.example
└── README.md
```

## Flutter (`mobile/`) — feature-based Clean Architecture

```
mobile/lib/
├── main.dart                         ProviderScope + TivoqApp
├── app/
│   ├── app.dart                      MaterialApp.router, tema bağlama
│   ├── router/
│   │   ├── app_router.dart           GoRouter + StatefulShellRoute (alt navigasyon)
│   │   └── routes.dart               Rota yolları/isimleri (tek kaynak)
│   └── shell/
│       └── app_shell.dart            NavigationBar + sekme gövdesi
├── core/
│   ├── brand/brand.dart              Ad, slogan, wordmark — marka varlıklarının TEK kaynağı
│   ├── config/app_config.dart        --dart-define ile ortam (API URL vb.)
│   ├── design_system/
│   │   ├── tokens/                   colors, typography, spacing, radius, motion
│   │   ├── theme/tivoq_theme.dart    Açık/koyu ThemeData token'lardan üretilir
│   │   ├── components/               TivoqButton, TivoqCard, TivoqTextField, StatusBadge,
│   │   │                             TivoqWordmark, SectionHeader, EmptyState, ...
│   │   └── design_system.dart        Barrel export
│   ├── network/                      Dio istemcisi, interceptor'lar, ApiException
│   ├── storage/                      flutter_secure_storage sarmalayıcı (token)
│   └── theme_mode/                   Tema modu durumu
└── features/
    ├── home/                         Ana ekran
    │   ├── data/  application/  presentation/
    ├── catalog/                      (Faz 2) ürün listesi, detay, arama
    ├── builder/                      (Faz 5) PC toplama
    ├── recommendation/               (Faz 6) bütçeye göre öneri
    ├── watchlist/                    (Faz 7) takip & alarm
    ├── system/                       Sunucu bilgisi / bağlantı durumu
    └── profile/                      Hesap, tema, hakkında

mobile/test/                          lib/ ile aynı ağaç yapısında testler
```

Kurallar: `presentation` → `application` → `data` yönünde bağımlılık; feature'lar birbirinin `data`
katmanını import etmez. Renk/boşluk/yarıçap değerleri **yalnızca** `design_system/tokens` içinde
tanımlanır; ekranlarda sabit `Color(0x…)`, `EdgeInsets.all(13)` yazılmaz.

## Spring Boot (`backend/`) — modüler monolith

```
backend/src/main/java/com/tivoq/
├── TivoqApplication.java
├── shared/                           Modül değil, "shared kernel" (Modulith: OPEN)
│   ├── config/                       Security, CORS, OpenAPI, Cache, Clock
│   ├── error/                        ProblemDetail üretimi, TivoqException hiyerarşisi, ErrorCode
│   └── web/                          RequestIdFilter, ortak web yardımcıları
├── system/                           Sistem bilgisi uçları (/api/v1/system/info)
├── user/            ┐
├── catalog/         │  Her modülde:
├── compatibility/   │    <modül>/                 ← modülün public API'si (servis arayüzleri, DTO'lar, olaylar)
├── merchant/        │    <modül>/api/             ← REST controller + istek/yanıt DTO'ları
├── pricing/         │    <modül>/internal/        ← servis implementasyonları (dışa kapalı)
├── productmatching/ │    <modül>/domain/          ← entity, value object, saf kurallar (dışa kapalı)
├── pcbuilder/       │    <modül>/infrastructure/  ← JPA repository, adapter (dışa kapalı)
├── recommendation/  │
├── watchlist/       │
├── notification/    │
└── admin/           ┘

backend/src/main/resources/
├── application.yml, application-dev.yml, application-prod.yml
└── db/migration/                     Flyway: V{n}__{açıklama}.sql (modül önekiyle: V2__catalog_core.sql)

backend/src/test/java/com/tivoq/
├── ModularityTests.java              Modül sınırları doğrulaması
├── support/                          Testcontainers temel sınıfları
└── <modül>/...                       Unit, slice (@WebMvcTest, @DataJpaTest) ve entegrasyon testleri
```
