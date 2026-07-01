import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../theme/app_theme.dart';
import '../models/bottle.dart';
import 'result_screen.dart';

/// Live camera QR scanner screen — "Scan under the cap".
class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> with WidgetsBindingObserver {
  late final MobileScannerController _controller;
  bool _torchOn = false;
  bool _handled = false; // debounce multiple detections firing navigation twice

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _controller = MobileScannerController(
      formats: const [BarcodeFormat.qrCode],
      detectionSpeed: DetectionSpeed.noDuplicates,
      facing: CameraFacing.back,
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!_controller.value.isInitialized) return;
    if (state == AppLifecycleState.inactive || state == AppLifecycleState.paused) {
      _controller.stop();
    } else if (state == AppLifecycleState.resumed) {
      _controller.start();
    }
  }

  void _toggleTorch() {
    setState(() => _torchOn = !_torchOn);
    _controller.toggleTorch();
  }

  void _onDetect(BarcodeCapture capture) {
    if (_handled) return;
    final barcodes = capture.barcodes;
    if (barcodes.isEmpty) return;
    final raw = barcodes.first.rawValue ?? '';
    _handled = true;

    // Demo routing: alternate result based on decoded content so the flow
    // is easy to exercise. In production, replace with an API verification call.
    final isSuspicious = raw.toUpperCase().contains('HK') || raw.isEmpty && false;
    final record = isSuspicious ? BottleRecord.suspiciousSample : BottleRecord.genuineSample;

    _controller.stop();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => ResultScreen(record: record)),
    ).then((_) => _handled = false);
  }

  /// Simulates a scan without needing an actual physical QR code present —
  /// useful for demoing the UI end-to-end.
  void _simulateScan(bool suspicious) {
    if (_handled) return;
    _handled = true;
    _controller.stop();
    final record = suspicious ? BottleRecord.suspiciousSample : BottleRecord.genuineSample;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => ResultScreen(record: record)),
    ).then((_) => _handled = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text('SCAN UNDER THE CAP'),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline_rounded),
            onPressed: () => _showHelpSheet(context),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                MobileScanner(controller: _controller, onDetect: _onDetect),
                const _ScannerOverlay(),
                Positioned(
                  bottom: 18,
                  left: 0,
                  right: 0,
                  child: Column(
                    children: [
                      const Text(
                        'Position the QR code',
                        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14.5),
                      ),
                      const Text(
                        'under the cap within the frame',
                        style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            color: AppColors.bg,
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.bgElevated,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.flash_on_rounded, color: AppColors.textSecondary, size: 20),
                      const SizedBox(width: 10),
                      const Text('Flashlight', style: TextStyle(fontSize: 14.5)),
                      const Spacer(),
                      Switch(
                        value: _torchOn,
                        activeThumbColor: AppColors.green,
                        onChanged: (_) => _toggleTorch(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.bgElevated,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('TIPS',
                          style: TextStyle(color: AppColors.green, fontWeight: FontWeight.w700, fontSize: 12, letterSpacing: 1)),
                      const SizedBox(height: 12),
                      const _TipRow(icon: Icons.open_in_full_rounded, title: 'Open the cap carefully', subtitle: 'The QR code is printed inside'),
                      const SizedBox(height: 10),
                      const _TipRow(icon: Icons.wb_sunny_outlined, title: 'Scan in good lighting', subtitle: 'Avoid glare and shadows'),
                      const SizedBox(height: 10),
                      const _TipRow(icon: Icons.verified_user_outlined, title: 'Each bottle has a unique QR code', subtitle: 'Never share or duplicate'),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                // Demo helper controls — remove once wired to a real backend.
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => _simulateScan(false),
                        child: const Text('Demo: Genuine', style: TextStyle(fontSize: 12.5)),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => _simulateScan(true),
                        child: const Text('Demo: Suspicious', style: TextStyle(fontSize: 12.5)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showHelpSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.bgElevated,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Need help scanning?', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
            SizedBox(height: 10),
            Text(
              'Twist off the bottle cap and look for a small printed QR code on the underside. '
              'Hold your phone steady about 10cm away and keep the code within the green frame.',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13.5, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}

class _TipRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  const _TipRow({required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(color: AppColors.greenSurface, borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, size: 17, color: AppColors.green),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600)),
              Text(subtitle, style: const TextStyle(fontSize: 12, color: AppColors.textTertiary)),
            ],
          ),
        ),
      ],
    );
  }
}

/// Darkened scrim with a bright green scan frame and animated scan line.
class _ScannerOverlay extends StatefulWidget {
  const _ScannerOverlay();

  @override
  State<_ScannerOverlay> createState() => _ScannerOverlayState();
}

class _ScannerOverlayState extends State<_ScannerOverlay> with SingleTickerProviderStateMixin {
  late final AnimationController _anim;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat(reverse: true);
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final frameSize = constraints.maxWidth * 0.68;
        return Stack(
          children: [
            ColorFiltered(
              colorFilter: ColorFilter.mode(Colors.black.withValues(alpha: 0.55), BlendMode.srcOut),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Container(decoration: const BoxDecoration(color: Colors.black, backgroundBlendMode: BlendMode.dstOut)),
                  Center(
                    child: Container(
                      width: frameSize,
                      height: frameSize,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Center(
              child: SizedBox(
                width: frameSize,
                height: frameSize,
                child: Stack(
                  children: [
                    _CornerBracket(alignment: Alignment.topLeft),
                    _CornerBracket(alignment: Alignment.topRight),
                    _CornerBracket(alignment: Alignment.bottomLeft),
                    _CornerBracket(alignment: Alignment.bottomRight),
                    AnimatedBuilder(
                      animation: _anim,
                      builder: (context, child) {
                        return Positioned(
                          top: _anim.value * (frameSize - 2),
                          left: 8,
                          right: 8,
                          child: Container(
                            height: 2,
                            decoration: BoxDecoration(
                              color: AppColors.green,
                              boxShadow: [BoxShadow(color: AppColors.green.withValues(alpha: 0.8), blurRadius: 6)],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _CornerBracket extends StatelessWidget {
  final Alignment alignment;
  const _CornerBracket({required this.alignment});

  @override
  Widget build(BuildContext context) {
    final isTop = alignment.y < 0;
    final isLeft = alignment.x < 0;
    return Align(
      alignment: alignment,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          border: Border(
            top: isTop ? const BorderSide(color: AppColors.green, width: 3.5) : BorderSide.none,
            bottom: !isTop ? const BorderSide(color: AppColors.green, width: 3.5) : BorderSide.none,
            left: isLeft ? const BorderSide(color: AppColors.green, width: 3.5) : BorderSide.none,
            right: !isLeft ? const BorderSide(color: AppColors.green, width: 3.5) : BorderSide.none,
          ),
          borderRadius: BorderRadius.only(
            topLeft: isTop && isLeft ? const Radius.circular(16) : Radius.zero,
            topRight: isTop && !isLeft ? const Radius.circular(16) : Radius.zero,
            bottomLeft: !isTop && isLeft ? const Radius.circular(16) : Radius.zero,
            bottomRight: !isTop && !isLeft ? const Radius.circular(16) : Radius.zero,
          ),
        ),
      ),
    );
  }
}
