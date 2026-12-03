# Tivoq

PC toplama, donanım uyumluluğu ve fiyat karşılaştırma platformu.

| Klasör | İçerik |
|---|---|
| [`backend/`](backend) | Spring Boot 3.5 / Java 21 modüler monolith |
| [`mobile/`](mobile) | Flutter (Android + iOS) uygulaması |
| [`docs/`](docs) | Ürün gereksinimleri, mimari, ADR'ler, yol haritası |

**Başlangıç noktası:** [Teknik mimari](docs/architecture/01-technical-architecture.md) ·
[Faz checklist'i](docs/roadmap/checklist.md)

## Gereksinimler

- JDK 21
- Docker (PostgreSQL + Redis ve entegrasyon testleri için)
- Flutter ≥ 3.32 (mobil)

## Backend'i çalıştırma

```powershell
docker compose up -d          # PostgreSQL 17 + Redis 7.4
cd backend
.\mvnw.cmd spring-boot:run    # dev profili, http://localhost:8080
```

- Swagger UI: http://localhost:8080/swagger-ui.html
- Sağlık: http://localhost:8080/actuator/health
- Sistem bilgisi: http://localhost:8080/api/v1/system/info

Testler:

```powershell
cd backend
.\mvnw.cmd verify
```

`TivoqApplicationIntegrationTest` (Testcontainers) Docker yoksa **atlanır**; CI'da Docker zorunludur.

Backend'i container olarak çalıştırmak için önce `.env.example` → `.env` kopyalayıp `TIVOQ_JWT_SECRET`
tanımlayın, sonra:

```powershell
docker compose --profile app up -d --build
```

## Mobil uygulamayı çalıştırma

Ayrıntılar: [mobile/README.md](mobile/README.md).

## Ortam değişkenleri

| Değişken | Varsayılan | Not |
|---|---|---|
| `TIVOQ_DB_URL` | `jdbc:postgresql://localhost:5432/tivoq` | |
| `TIVOQ_DB_USER` / `TIVOQ_DB_PASSWORD` | `tivoq` / (dev: `tivoq_dev_password`) | |
| `TIVOQ_REDIS_HOST` / `TIVOQ_REDIS_PORT` | `localhost` / `6379` | |
| `TIVOQ_JWT_SECRET` | dev profilinde geliştirme anahtarı | **prod'da zorunlu**, Base64, ≥ 256 bit |
| `TIVOQ_CORS_ALLOWED_ORIGINS` | dev: `http://localhost:3000,…` | Virgülle ayrılmış tam origin listesi |
| `SPRING_PROFILES_ACTIVE` | `dev` | `dev` \| `prod`; demo katalog için `dev,demo` (doğrulanmamış, fiyatsız; `prod` ile açılmaz) |

## Ürün ilkeleri (özet)

Uyumsuz sistem önerilmez · bilinmeyen veri uyumlu sayılmaz · farklı varyantlar birleştirilmez ·
gerçek olmayan fiyat/stok gösterilmez · entegre edilmeyen mağaza entegre gibi gösterilmez.
