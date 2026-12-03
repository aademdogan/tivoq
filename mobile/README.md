# Tivoq Mobile (Flutter)

## Çalıştırma

```powershell
flutter pub get
flutter analyze
flutter test
```

### Windows: ASCII olmayan yol sorunu

Dart araç zinciri, `C:\Users\MSİ\...` gibi `İ` içeren yolları bozuyor (native-asset kancaları
"yol bulunamadı" hatası verir). Bu yüzden:

- Proje `C:\dev\tivoq` altında tutulur.
- Pub önbelleği kullanıcı ortam değişkeniyle ASCII bir yola alınmıştır: `PUB_CACHE=C:\src\pub-cache`.
- Flutter SDK: `C:\src\flutter`.

Yeni bir makinede aynı sorun varsa önbelleği şöyle taşıyın:

```powershell
[Environment]::SetEnvironmentVariable("PUB_CACHE", "C:\src\pub-cache", "User")
```

### Android emülatöründe yerel backend

Yerel backend `http://10.0.2.2:8080` üzerinden çağrılır. Android 9+ şifresiz HTTP'yi engellediği için
yalnızca **debug** manifestine (`android/app/src/debug/AndroidManifest.xml`) şunu ekleyin:

```xml
<application android:usesCleartextTraffic="true" />
```

### Farklı bir sunucu

```powershell
flutter run --dart-define=TIVOQ_API_BASE_URL=https://api.staging.example
```

## Mimari

- `lib/core/design_system/` — token'lar (renk, tipografi, boşluk, yarıçap, hareket), açık/koyu tema,
  bileşenler. Ekranlarda sabit renk/boşluk değeri yazılmaz.
- `lib/core/brand/brand.dart` — marka adı, slogan (geçici), logo durumu. Tek kaynak.
- `lib/features/<feature>/{data,application,presentation}` — feature-based Clean Architecture.
- State: Riverpod 3 (kod üretimsiz). Navigasyon: GoRouter `StatefulShellRoute`. HTTP: Dio
  (`X-Request-Id` ve Bearer token interceptor'ları). Hatalar backend'in ProblemDetail gövdesinden
  `ApiException`'a çevrilir.
- Uyumluluk ve eşleştirme kararları **backend'de** verilir; mobil yalnızca sonucu gösterir.

## Sürüm

`pubspec.yaml` `version` değiştiğinde `lib/core/config/app_config.dart` → `appVersion` da güncellenmelidir;
sunucu `minSupportedClientVersion` ile karşılaştırıp eski istemcileri güncellemeye yönlendirir.
