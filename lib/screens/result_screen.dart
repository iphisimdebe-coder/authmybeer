import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/bottle.dart';
import '../widgets/common.dart';
import 'scan_screen.dart';

class ResultScreen extends StatelessWidget {
  final BottleRecord record;
  const ResultScreen({super.key, required this.record});

  @override
  Widget build(BuildContext context) {
    final genuine = record.isGenuine;
    final accent = genuine ? AppColors.green : AppColors.red;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text('VERIFICATION RESULT'),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.ios_share_rounded, size: 20)),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          child: Column(
            children: [
              const SizedBox(height: 8),
              StatusShield(positive: genuine),
              const SizedBox(height: 14),
              Text(
                genuine ? 'GENUINE' : 'SUSPICIOUS',
                style: TextStyle(color: accent, fontWeight: FontWeight.w800, fontSize: 24, letterSpacing: 0.5),
              ),
              const SizedBox(height: 4),
              Text(
                genuine ? 'This bottle is verified' : 'This bottle could be counterfeit',
                style: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
              ),
              const SizedBox(height: 22),
              AppCard(
                borderColor: genuine ? AppColors.greenBorder : AppColors.redBorder,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 56,
                          height: 76,
                          decoration: BoxDecoration(
                            color: AppColors.bgElevated2,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Icon(Icons.sports_bar_rounded, color: AppColors.textSecondary.withValues(alpha: 0.6)),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            record.name,
                            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, height: 1.25),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(child: KeyValueRow(label: 'Bottle ID', value: record.bottleId)),
                        Expanded(child: KeyValueRow(label: 'Batch Number', value: record.batchNumber)),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(child: KeyValueRow(label: 'Manufactured', value: record.manufactured)),
                        Expanded(child: KeyValueRow(label: 'Brewery', value: record.brewery)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              if (!genuine) _SuspiciousLocationBanner(record: record),
              if (!genuine) const SizedBox(height: 14),

              if (genuine) _ScanTimeline(record: record),
              if (genuine) const SizedBox(height: 14),

              AppCard(
                borderColor: genuine ? AppColors.border : AppColors.redBorder,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SectionLabel(genuine ? 'VERIFICATION CHECKS' : 'REASON', color: genuine ? null : AppColors.red),
                    const SizedBox(height: 14),
                    if (genuine)
                      ...record.checks.map((c) => _CheckRow(check: c))
                    else
                      ...record.suspiciousReasons.map((r) => _ReasonRow(text: r)),
                  ],
                ),
              ),
              const SizedBox(height: 22),

              if (!genuine) ...[
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.flag_rounded, size: 18),
                    label: const Text('REPORT THIS BOTTLE'),
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.red, foregroundColor: Colors.white),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => _scanAnother(context),
                    style: OutlinedButton.styleFrom(side: const BorderSide(color: AppColors.red)),
                    child: const Text('SCAN ANOTHER BOTTLE', style: TextStyle(color: AppColors.red)),
                  ),
                ),
              ] else
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => _scanAnother(context),
                    child: const Text('SCAN ANOTHER BOTTLE'),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _scanAnother(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const ScanScreen()),
    );
  }
}

class _ScanTimeline extends StatelessWidget {
  final BottleRecord record;
  const _ScanTimeline({required this.record});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (int i = 0; i < record.scanHistory.length; i++) ...[
            _LocationRow(loc: record.scanHistory[i], accent: AppColors.green),
            if (i != record.scanHistory.length - 1) const SizedBox(height: 14),
          ],
        ],
      ),
    );
  }
}

class _SuspiciousLocationBanner extends StatelessWidget {
  final BottleRecord record;
  const _SuspiciousLocationBanner({required this.record});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      borderColor: AppColors.redBorder,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.warning_rounded, color: AppColors.red, size: 18),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'THIS BOTTLE ID WAS PREVIOUSLY SCANNED IN A DIFFERENT LOCATION',
                  style: TextStyle(color: AppColors.red, fontWeight: FontWeight.w700, fontSize: 12.5, height: 1.4),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          for (int i = 0; i < record.scanHistory.length; i++) ...[
            _LocationRow(loc: record.scanHistory[i], accent: AppColors.red),
            if (i != record.scanHistory.length - 1) const SizedBox(height: 14),
          ],
        ],
      ),
    );
  }
}

class _LocationRow extends StatelessWidget {
  final ScanLocation loc;
  final Color accent;
  const _LocationRow({required this.loc, required this.accent});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.location_on_rounded, color: accent, size: 18),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(loc.label, style: const TextStyle(fontSize: 12, color: AppColors.textTertiary, fontWeight: FontWeight.w600)),
              const SizedBox(height: 2),
              Text(loc.city, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
              Text(loc.dateTime, style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary)),
            ],
          ),
        ),
      ],
    );
  }
}

class _CheckRow extends StatelessWidget {
  final VerificationCheck check;
  const _CheckRow({required this.check});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          const Icon(Icons.check_circle_rounded, color: AppColors.green, size: 18),
          const SizedBox(width: 10),
          Expanded(child: Text(check.label, style: const TextStyle(fontSize: 13.5))),
        ],
      ),
    );
  }
}

class _ReasonRow extends StatelessWidget {
  final String text;
  const _ReasonRow({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          const Icon(Icons.cancel_rounded, color: AppColors.red, size: 18),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 13.5))),
        ],
      ),
    );
  }
}
