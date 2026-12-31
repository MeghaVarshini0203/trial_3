import 'dart:io';

/// Generates and saves a downloadable Cashora ATM Safety completion certificate (SVG).
class CertificateService {
  const CertificateService();

  Future<File> generateCertificate({
    required String learnerName,
    required String difficultyLabel,
    required int score,
    required int total,
    required int percentage,
    Directory? outputDirectory,
  }) async {
    final displayName = _escapeXml(
      learnerName.trim().isEmpty ? 'Cashora Learner' : learnerName.trim(),
    );
    final safeLevelLabel = _escapeXml(difficultyLabel);
    final now = DateTime.now();
    final dateText =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

    final svg = '''<svg xmlns="http://www.w3.org/2000/svg" width="1200" height="800" viewBox="0 0 1200 800">
  <rect width="1200" height="800" fill="#FFFFFF"/>
  <rect x="24" y="24" width="1152" height="752" fill="none" stroke="#0F2744" stroke-width="18"/>
  <rect x="44" y="44" width="1112" height="712" fill="none" stroke="#0D9488" stroke-width="4"/>
  <rect x="44" y="44" width="1112" height="140" fill="#0F2744"/>
  <text x="600" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="22" font-weight="700" fill="#2DD4BF" letter-spacing="2">CASHORA • ATM SAFETY EDUCATION</text>
  <text x="600" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="36" font-weight="800" fill="#FFFFFF" letter-spacing="1">CERTIFICATE OF COMPLETION</text>
  <text x="600" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="24" fill="#52657A">This certifies that</text>
  <text x="600" y="335" text-anchor="middle" font-family="Arial, sans-serif" font-size="48" font-weight="800" fill="#0F2744">$displayName</text>
  <text x="600" y="410" text-anchor="middle" font-family="Arial, sans-serif" font-size="26" fill="#1E293B">has successfully completed the $safeLevelLabel ATM Safety Quiz</text>
  <text x="600" y="485" text-anchor="middle" font-family="Arial, sans-serif" font-size="34" font-weight="800" fill="#0D9488">Score: $score / $total ($percentage%)</text>
  <text x="600" y="650" text-anchor="middle" font-family="Arial, sans-serif" font-size="20" font-weight="600" fill="#52657A">Issued on $dateText • Your safety, our priority.</text>
</svg>
''';

    final dir = outputDirectory ?? Directory.systemTemp;
    final fileSlug = difficultyLabel.toLowerCase().replaceAll(' ', '_');
    final file = File(
      '${dir.path}${Platform.pathSeparator}cashora_certificate_$fileSlug.svg',
    );
    file.writeAsStringSync(svg, flush: true);
    return file;
  }

  String _escapeXml(String input) {
    return input
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;')
        .replaceAll("'", '&apos;');
  }
}
