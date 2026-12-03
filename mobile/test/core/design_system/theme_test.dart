import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tivoq/core/design_system/design_system.dart';

void main() {
  for (final entry in {'açık': TivoqTheme.light(), 'koyu': TivoqTheme.dark()}.entries) {
    group('${entry.key} tema', () {
      final theme = entry.value;

      test('Material 3 ve durum renkleri tanımlı', () {
        expect(theme.useMaterial3, isTrue);
        expect(theme.extension<TivoqStatusColors>(), isNotNull);
      });

      test('birincil renk ile üzerindeki metin yeterli kontrastta (WCAG AA ≥ 4.5)', () {
        final scheme = theme.colorScheme;
        expect(_contrast(scheme.primary, scheme.onPrimary), greaterThanOrEqualTo(4.5));
        expect(_contrast(scheme.surface, scheme.onSurface), greaterThanOrEqualTo(4.5));
      });

      test('durum rozet metinleri arka planlarında okunaklı (≥ 4.5)', () {
        final status = theme.extension<TivoqStatusColors>()!;
        for (final tone in StatusTone.values) {
          final c = status.of(tone);
          expect(_contrast(c.background, c.foreground), greaterThanOrEqualTo(4.5), reason: tone.name);
        }
      });
    });
  }

  testWidgets('StatusBadge ikon ve metni birlikte gösterir', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: TivoqTheme.light(),
        home: const Scaffold(body: StatusBadge(tone: StatusTone.critical, label: 'Uyumsuz')),
      ),
    );
    expect(find.text('Uyumsuz'), findsOneWidget);
    expect(find.byIcon(Icons.cancel_rounded), findsOneWidget);
  });
}

double _contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final hi = la > lb ? la : lb;
  final lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}
