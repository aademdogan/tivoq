import 'package:flutter/material.dart';

/// Ham renk paleti. Ekranlar bu değerleri DOĞRUDAN kullanmaz; yalnızca tema
/// (`ColorScheme`, [TivoqStatusColors]) üzerinden erişir.
abstract final class TivoqPalette {
  // Marka — elektrik turkuazı (birincil), ultraviyole (ikincil vurgu)
  static const Color teal700 = Color(0xFF0B6E67);
  static const Color teal600 = Color(0xFF0E7C74);
  static const Color teal300 = Color(0xFF2DD4BF);
  static const Color teal100 = Color(0xFFCCF5EF);
  static const Color teal950 = Color(0xFF00201C);

  static const Color violet600 = Color(0xFF5B47E0);
  static const Color violet300 = Color(0xFFA99BFF);
  static const Color violet100 = Color(0xFFE6E1FF);
  static const Color violet950 = Color(0xFF1A1050);

  // Nötr — mürekkep (koyu) ve kağıt (açık) yüzeyler
  static const Color ink950 = Color(0xFF080B12);
  static const Color ink900 = Color(0xFF0B0F17);
  static const Color ink850 = Color(0xFF111723);
  static const Color ink800 = Color(0xFF161D2B);
  static const Color ink750 = Color(0xFF1C2434);
  static const Color ink700 = Color(0xFF2A3446);
  static const Color ink500 = Color(0xFF5B6678);
  static const Color ink300 = Color(0xFF9AA4B5);
  static const Color ink100 = Color(0xFFE6EAF2);

  static const Color paper0 = Color(0xFFFFFFFF);
  static const Color paper50 = Color(0xFFF7F8FA);
  static const Color paper100 = Color(0xFFF0F2F6);
  static const Color paper200 = Color(0xFFE4E8EF);
  static const Color paper300 = Color(0xFFD3D9E3);
  static const Color slate600 = Color(0xFF4A5568);
  static const Color slate900 = Color(0xFF111827);

  // Anlamsal durumlar (uyumluluk, stok, fiyat değişimi)
  static const Color green600 = Color(0xFF166534); // #15803D açık zeminde AA'yı (4.5) kıl payı kaçırıyordu
  static const Color green300 = Color(0xFF4ADE80);
  static const Color amber600 = Color(0xFFB45309);
  static const Color amber300 = Color(0xFFFBBF24);
  static const Color red600 = Color(0xFFC62828);
  static const Color red300 = Color(0xFFF87171);
  static const Color blueGrey600 = Color(0xFF475569);
  static const Color blueGrey300 = Color(0xFF94A3B8);
}
