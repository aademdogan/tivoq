# 06 — Bağımlılıklar ve Sürüm Tercihleri

Sürümler 2026-12-03 tarihinde Maven Central'dan kontrol edildi (backend). Flutter paket sürümleri
`flutter pub get` ile doğrulanmalıdır (bu makinede Flutter SDK kurulu değil — bkz. README).

## Backend

| Bileşen | Sürüm | Gerekçe |
|---|---|---|
| Java | 21 (LTS) | 17+ şartı; Boot 3.5 ile tam uyumlu; record/sealed/pattern matching |
| Spring Boot | 3.5.16 | 3.x serisinin son bakım sürümü (4.x bilinçli olarak ertelendi) |
| Maven | 3.9.x (wrapper ile) | |
| spring-boot-starter-web / validation / data-jpa / security / data-redis / cache / actuator | Boot BOM | |
| spring-boot-starter-oauth2-resource-server | Boot BOM | JWT doğrulama/üretme (Nimbus) — ayrıca jjwt eklenmedi |
| PostgreSQL JDBC + `flyway-database-postgresql` | Boot BOM | Flyway 10+ PostgreSQL desteği ayrı modülde |
| springdoc-openapi-starter-webmvc-ui | 2.8.17 | Boot 3.5 hattı ile uyumlu 2.8.x serisi |
| spring-modulith-api | 1.4.14 | Yalnızca anotasyonlar (`@ApplicationModule`, OPEN shared kernel); çalışma zamanı davranışı yok |
| spring-modulith-starter-test (test) | 1.4.14 | Modül sınırlarını her build'de doğrulamak için |
| JUnit 5, Mockito, AssertJ (spring-boot-starter-test) | Boot BOM | |
| Testcontainers (postgresql, junit-jupiter) | Boot BOM | Gerçek PostgreSQL/Redis ile entegrasyon testi |
| PostgreSQL imajı | `postgres:17-alpine` | |
| Redis imajı | `redis:7.4-alpine` | |

Bilinçli olarak **eklenmeyenler:** Lombok (record'lar ve IDE yeterli, annotation processing sürprizi yok),
MapStruct (Faz 2'de mapper sayısı artarsa yeniden değerlendirilecek), Kafka/RabbitMQ, jjwt, Bucket4j
(rate limiting Faz 5'te değerlendirilecek).

## Flutter

| Paket | Kısıt | Amaç |
|---|---|---|
| Flutter SDK | ≥ 3.32 (Dart ≥ 3.8) | `CardThemeData`, `Color.withValues` API'leri |
| flutter_riverpod | ^3.0.0 | State management (kod üretimi olmadan Notifier/FutureProvider) |
| go_router | ^16.0.0 | Navigasyon, `StatefulShellRoute` |
| dio | ^5.8.0 | HTTP |
| flutter_secure_storage | ^10.0.0 (çözülen 10.3.4) | Token saklama |
| freezed_annotation / freezed | ^3.0.0 | Immutable modeller (Faz 2 DTO'ları) |
| json_annotation / json_serializable | ^4.12.0 / ^6.9.0 | JSON (json_serializable 6.x, json_annotation ≥ 4.12 ister) |
| build_runner | ^2.4.0 | Kod üretimi |
| flutter_lints | ^6.0.0 | Lint |
| flutter_localizations | SDK | Türkçe Material metinleri |

> **Doğrulandı (2026-12-03):** Flutter 3.50.1 / Dart 3.14 ile `flutter pub get`, `flutter analyze`
> (0 hata/uyarı) ve `flutter test` (29/29) çalıştı. Not: Flutter 3.47+ `package:flutter/material.dart`'ı
> `material_ui` paketine taşıdı; geçiş checklist'te açık iş olarak duruyor.
>
> **Windows yol uyarısı:** Dart araç zinciri `İ` gibi ASCII olmayan karakter içeren yolları (ör.
> `C:\Users\MSİ\...`) küçük harfe çevirirken bozuyor; native-asset kancaları derlenemiyor. Proje ve pub
> önbelleği ASCII bir yolda olmalı. Uygulanan çözüm: proje `C:\dev\tivoq`, `PUB_CACHE=C:\src\pub-cache`
> (kullanıcı ortam değişkeni), Flutter SDK `C:\src\flutter`.

Grafik kütüphanesi (fiyat geçmişi) ve `intl` (TL biçimlendirme) Faz 2–4'te ihtiyaç doğduğunda eklenecek.
