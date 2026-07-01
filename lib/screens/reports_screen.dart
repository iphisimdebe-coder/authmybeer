import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/common.dart';
import 'home_screen.dart';
import 'scan_screen.dart';
import 'history_screen.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  void _onNavTap(BuildContext context, int index) {
    if (index == 0) {
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const HomeScreen()));
    } else if (index == 1) {
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ScanScreen()));
    } else if (index == 2) {
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const HistoryScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(title: const Text('REPORTS')),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  AppCard(
                    borderColor: AppColors.redBorder,
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: const BoxDecoration(color: AppColors.redSurface, shape: BoxShape.circle),
                          child: const Icon(Icons.flag_rounded, color: AppColors.red, size: 20),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text('3 counterfeit alerts nearby', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5)),
                              SizedBox(height: 2),
                              Text('In Johannesburg over the last 30 days',
                                  style: TextStyle(fontSize: 12, color: AppColors.textTertiary)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const SectionLabel('YOUR REPORTS'),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(24),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.bgElevated,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: const Column(
                      children: [
                        Icon(Icons.shield_outlined, color: AppColors.textTertiary, size: 32),
                        SizedBox(height: 10),
                        Text('No reports submitted yet', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5)),
                        SizedBox(height: 4),
                        Text('Reports you file on suspicious bottles will appear here.',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 12, color: AppColors.textTertiary)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            AppBottomNav(currentIndex: 3, onTap: (i) => _onNavTap(context, i)),
          ],
        ),
      ),
    );
  }
}
