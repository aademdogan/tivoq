/// Basit semantik sürüm karşılaştırması (`MAJOR.MINOR.PATCH`, ön ek/sonek yok sayılır).
///
/// Geçersiz biçimde [FormatException] fırlatır; sessizce "uyumlu" varsaymaz.
int compareSemver(String a, String b) {
  final pa = _parse(a);
  final pb = _parse(b);
  for (var i = 0; i < 3; i++) {
    final diff = pa[i].compareTo(pb[i]);
    if (diff != 0) return diff;
  }
  return 0;
}

bool isVersionAtLeast(String version, String minimum) => compareSemver(version, minimum) >= 0;

final RegExp _semver = RegExp(r'^v?(\d+)\.(\d+)\.(\d+)(?:[-+].*)?$');

List<int> _parse(String input) {
  final match = _semver.firstMatch(input.trim());
  if (match == null) {
    throw FormatException('Geçersiz sürüm: $input');
  }
  return [for (var g = 1; g <= 3; g++) int.parse(match.group(g)!)];
}
