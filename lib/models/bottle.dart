enum VerificationStatus { genuine, suspicious }

class ScanLocation {
  final String label;
  final String city;
  final String dateTime;
  const ScanLocation({required this.label, required this.city, required this.dateTime});
}

class VerificationCheck {
  final String label;
  final bool passed;
  const VerificationCheck({required this.label, required this.passed});
}

class BottleRecord {
  final String name;
  final String bottleId;
  final String batchNumber;
  final String manufactured;
  final String brewery;
  final String imageAsset;
  final VerificationStatus status;
  final List<ScanLocation> scanHistory;
  final List<VerificationCheck> checks;
  final List<String> suspiciousReasons;

  const BottleRecord({
    required this.name,
    required this.bottleId,
    required this.batchNumber,
    required this.manufactured,
    required this.brewery,
    required this.imageAsset,
    required this.status,
    required this.scanHistory,
    required this.checks,
    this.suspiciousReasons = const [],
  });

  bool get isGenuine => status == VerificationStatus.genuine;

  /// Demo fixture matching the "GENUINE" mock screen.
  static final genuineSample = BottleRecord(
    name: 'Carling Black Label Beer',
    bottleId: 'BL-2026-000000123',
    batchNumber: '24061A16',
    manufactured: '01 June 2026',
    brewery: 'Johannesburg Plant',
    imageAsset: '',
    status: VerificationStatus.genuine,
    scanHistory: const [
      ScanLocation(label: 'First Verified', city: 'Durban, South Africa', dateTime: '11 Jun 2026 · 14:32'),
      ScanLocation(label: 'This Scan', city: 'Johannesburg, South Africa', dateTime: '11 Jun 2026 · 15:03'),
    ],
    checks: const [
      VerificationCheck(label: 'Unique QR code verified', passed: true),
      VerificationCheck(label: 'Batch number match', passed: true),
      VerificationCheck(label: 'Label & packaging authentic', passed: true),
      VerificationCheck(label: 'No previous suspicious scans', passed: true),
    ],
  );

  /// Demo fixture matching the "SUSPICIOUS" mock screen.
  static final suspiciousSample = BottleRecord(
    name: 'Heineken Lager Beer',
    bottleId: 'HK-2026-000000789',
    batchNumber: 'L1234A',
    manufactured: '15 May 2026',
    brewery: 'Amsterdam Plant',
    imageAsset: '',
    status: VerificationStatus.suspicious,
    scanHistory: const [
      ScanLocation(label: 'Previous Scan', city: 'Durban, South Africa', dateTime: '10 Jun 2026 · 10:21'),
      ScanLocation(label: 'This Scan', city: 'Johannesburg, South Africa', dateTime: '11 Jun 2026 · 15:03'),
    ],
    checks: const [],
    suspiciousReasons: const [
      'Bottle ID already scanned elsewhere',
      'Batch number mismatch',
      'Packaging details do not match',
    ],
  );
}
