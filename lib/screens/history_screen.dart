import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/bottle.dart';
import '../widgets/bottom_nav.dart';
import 'result_screen.dart';
import 'home_screen.dart';
import 'scan_screen.dart';
import 'reports_screen.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  static final _entries = [
    BottleRecord.genuineSample,
    BottleRecord.suspiciousSample,
    BottleRecord.genuineSample,
  ];

  void _onNavTap(BuildContext context, int index) {
    if (index == 0) {
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const HomeScreen()));
    } else if (index == 1) {
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ScanScreen()));
    } else if (index == 3) {
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const ReportsScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(title: const Text('SCAN HISTORY')),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: _entries.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, i) {
                  final r = _entries[i];
                  final accent = r.isGenuine ? AppColors.green : AppColors.red;
                  return InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => ResultScreen(record: r))),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.bgElevated,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.12),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              r.isGenuine ? Icons.verified_rounded : Icons.error_rounded,
                              color: accent,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(r.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5)),
                                const SizedBox(height: 2),
                                Text(r.scanHistory.last.dateTime,
                                    style: const TextStyle(fontSize: 12, color: AppColors.textTertiary)),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right_rounded, color: AppColors.textTertiary),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            AppBottomNav(currentIndex: 2, onTap: (i) => _onNavTap(context, i)),
          ],
        ),
      ),
    );
  }
}
