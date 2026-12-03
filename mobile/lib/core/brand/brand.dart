/// Tivoq marka varlıklarının TEK kaynağı.
///
/// Logo henüz kesinleşmedi: şimdilik metin tabanlı geçici wordmark kullanılır
/// ([TivoqWordmark]). Slogan da onay bekleyen geçici bir metindir; nihai marka
/// kararı verildiğinde yalnızca bu dosya ve design system güncellenir.
abstract final class Brand {
  static const String name = 'Tivoq';

  /// GEÇİCİ — onaylanmadı.
  static const String tagline = 'Doğru parça. Doğru fiyat.';

  static const String shortDescription =
      'Uyumlu parçaları seç, mağaza fiyatlarını karşılaştır, bütçene uygun sistemi topla.';

  /// Logo durumunu kodda açıkça işaretler; nihai logo gelene kadar `true`.
  static const bool isLogoProvisional = true;
}
