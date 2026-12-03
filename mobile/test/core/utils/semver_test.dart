import 'package:flutter_test/flutter_test.dart';
import 'package:tivoq/core/utils/semver.dart';

void main() {
  group('compareSemver', () {
    test('eşit sürümler', () => expect(compareSemver('1.2.3', '1.2.3'), 0));
    test('sayısal karşılaştırır, metinsel değil', () => expect(compareSemver('0.10.0', '0.9.9'), greaterThan(0)));
    test('major önceliklidir', () => expect(compareSemver('2.0.0', '1.99.99'), greaterThan(0)));
    test('v öneki ve build soneki yok sayılır', () => expect(compareSemver('v1.2.3+45', '1.2.3'), 0));
  });

  group('isVersionAtLeast', () {
    test('minimumun altı reddedilir', () => expect(isVersionAtLeast('0.1.0', '0.2.0'), isFalse));
    test('minimuma eşit kabul edilir', () => expect(isVersionAtLeast('0.2.0', '0.2.0'), isTrue));
  });

  test('geçersiz sürüm sessizce uyumlu sayılmaz', () {
    expect(() => compareSemver('1.2', '1.2.0'), throwsFormatException);
    expect(() => compareSemver('abc', '1.0.0'), throwsFormatException);
  });
}
