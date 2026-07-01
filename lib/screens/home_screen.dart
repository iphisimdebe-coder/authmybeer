import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/bottom_nav.dart';
import 'scan_screen.dart';
import 'history_screen.dart';
import 'reports_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _openScan() {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (_, _, _) => const ScanScreen(),
        transitionsBuilder: (_, anim, _, child) => FadeTransition(opacity: anim, child: child),
      ),
    );
  }

  void _onNavTap(int index) {
    if (index == 1) {
      _openScan();
      return;
    }
    if (index == 2) {
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const HistoryScreen()));
      return;
    }
    if (index == 3) {
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ReportsScreen()));
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _TopBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 4),
                    const Text(
                      'REAL PROTECTION',
                      style: TextStyle(
                        color: AppColors.green,
                        fontWeight: FontWeight.w700,
                        fontSize: 12.5,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'STARTS UNDER\nTHE CAP',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w800,
                        fontSize: 28,
                        height: 1.15,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Every bottle has a unique QR code hidden\nunder the cap. Open the cap and scan\nto verify authenticity.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.textSecondary, fontSize: 13.5, height: 1.5),
                    ),
                    const SizedBox(height: 28),
                    const _BottleHero(),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _openScan,
                        icon: const Icon(Icons.qr_code_scanner_rounded, size: 20),
                        label: const Text('SCAN A BOTTLE'),
                        style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 17)),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _HowItWorksCard(onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const _HowItWorksScreen()),
                    )),
                  ],
                ),
              ),
            ),
            AppBottomNav(currentIndex: 0, onTap: _onNavTap),
          ],
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
      child: Row(
        children: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.menu_rounded, color: AppColors.textPrimary),
          ),
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: AppColors.greenSurface,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.greenBorder),
            ),
            child: const Icon(Icons.shield_rounded, color: AppColors.green, size: 16),
          ),
          const SizedBox(width: 10),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('AUTHCHECK', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, letterSpacing: 0.3)),
              Text('Scan · Verify · Protect',
                  style: TextStyle(fontSize: 10.5, color: AppColors.textTertiary, fontWeight: FontWeight.w500)),
            ],
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded, color: AppColors.textPrimary),
          ),
        ],
      ),
    );
  }
}

class _BottleHero extends StatelessWidget {
  const _BottleHero();

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.05,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: RadialGradient(
                radius: 0.9,
                colors: [AppColors.greenSurface.withValues(alpha: 0.6), AppColors.bg],
              ),
              border: Border.all(color: AppColors.borderSubtle),
            ),
          ),
          Icon(Icons.sports_bar_rounded, size: 120, color: AppColors.textSecondary.withValues(alpha: 0.35)),
          Positioned(
            top: 24,
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.bgElevated,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.greenBorder),
              ),
              child: const Icon(Icons.qr_code_2_rounded, size: 46, color: AppColors.textPrimary),
            ),
          ),
          Positioned(
            top: 68,
            child: Text('BL-2026-000000123',
                style: TextStyle(fontSize: 9, color: AppColors.textTertiary, letterSpacing: 0.4)),
          ),
        ],
      ),
    );
  }
}

class _HowItWorksCard extends StatelessWidget {
  final VoidCallback onTap;
  const _HowItWorksCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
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
              decoration: BoxDecoration(color: AppColors.greenSurface, borderRadius: BorderRadius.circular(12)),
              child: const Icon(Icons.lock_rounded, color: AppColors.green, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('How it works', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5)),
                  SizedBox(height: 3),
                  Text('Unique QR · Verified Data\nScan History · Community Alerts',
                      style: TextStyle(fontSize: 11.5, color: AppColors.textTertiary, height: 1.4)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: AppColors.textTertiary),
          ],
        ),
      ),
    );
  }
}

class _HowItWorksScreen extends StatelessWidget {
  const _HowItWorksScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('HOW IT WORKS')),
      body: const Padding(
        padding: EdgeInsets.all(20),
        child: Text(
          'Placeholder screen — wire up detailed onboarding content here.',
          style: TextStyle(color: AppColors.textSecondary),
        ),
      ),
    );
  }
}
