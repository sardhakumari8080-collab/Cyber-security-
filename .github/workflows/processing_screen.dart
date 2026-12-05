import 'dart:async';
import 'dart:ui' show FontFeature;
import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/app_header.dart';

/// Step 4 — Visual Processing with a purely local countdown (no server calls).
class ProcessingScreen extends StatefulWidget {
  final VoidCallback onRestart;
  const ProcessingScreen({super.key, required this.onRestart});

  @override
  State<ProcessingScreen> createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends State<ProcessingScreen> {
  static const int total = 24 * 3600;
  int left = total - 3;
  bool paused = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!paused && mounted) {
        setState(() => left = left > 0 ? left - 1 : 0);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _fmt {
    final h = (left ~/ 3600).toString().padLeft(2, '0');
    final m = ((left % 3600) ~/ 60).toString().padLeft(2, '0');
    final s = (left % 60).toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 28),
      children: [
        _notice(),
        const SizedBox(height: 16),
        _countCard(),
        const SizedBox(height: 16),
        _archCard(),
        const SizedBox(height: 22),
        PrimaryButton(
            label: 'RESTART DEMO', icon: Icons.refresh, onTap: widget.onRestart),
      ],
    );
  }

  Widget _notice() {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF6E9),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFF3DCAE)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('📣', style: TextStyle(fontSize: 20)),
          SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Important Notice',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                SizedBox(height: 3),
                Text(
                    'Local visual countdown only. No real KYC verification or server call occurs.',
                    style: TextStyle(
                        fontSize: 12, color: Color(0xFF7A6A46), height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _countCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.line),
        boxShadow: const [
          BoxShadow(color: Color(0x0F101E46), blurRadius: 20, offset: Offset(0, 8)),
        ],
      ),
      child: Column(
        children: [
          const Text('VISUAL DEMO COUNTDOWN',
              style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                  color: AppColors.muted)),
          const SizedBox(height: 12),
          SizedBox(
            width: 170,
            height: 170,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 170,
                  height: 170,
                  child: CircularProgressIndicator(
                    value: left / total,
                    strokeWidth: 12,
                    backgroundColor: const Color(0xFFEEF1F8),
                    valueColor:
                        const AlwaysStoppedAnimation(AppColors.blue2),
                    strokeCap: StrokeCap.round,
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(_fmt,
                        style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1,
                            fontFeatures: [FontFeature.tabularFigures()])),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                          color: AppColors.blue2,
                          borderRadius: BorderRadius.circular(20)),
                      child: const Text('VISUAL DEMO',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
                color: AppColors.field,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.line)),
            child: const Text('KDJHFJJF',
                style: TextStyle(fontWeight: FontWeight.w700, letterSpacing: 1)),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _ghost(paused ? Icons.play_arrow : Icons.pause,
                  paused ? 'Resume' : 'Pause',
                  () => setState(() => paused = !paused)),
              const SizedBox(width: 10),
              _ghost(Icons.refresh, 'Reset',
                  () => setState(() => left = total)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _ghost(IconData ic, String label, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.line, width: 1.5),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(ic, size: 16, color: const Color(0xFF41507A)),
              const SizedBox(width: 6),
              Text(label,
                  style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF41507A))),
            ],
          ),
        ),
      ),
    );
  }

  Widget _archCard() {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF17306B), Color(0xFF2A4AA0), Color(0xFF8A1F2F)],
        ),
      ),
      padding: const EdgeInsets.all(14),
      alignment: Alignment.bottomLeft,
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Tag(),
          SizedBox(height: 6),
          Text('Central UI Architecture',
              style: TextStyle(
                  color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700)),
          Text('Blue · White · Red Design System — Local Demo',
              style: TextStyle(color: Colors.white70, fontSize: 11)),
        ],
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
          color: AppColors.red, borderRadius: BorderRadius.circular(6)),
      child: const Text('DEMO MODE',
          style: TextStyle(
              color: Colors.white, fontSize: 9, fontWeight: FontWeight.w800)),
    );
  }
}
