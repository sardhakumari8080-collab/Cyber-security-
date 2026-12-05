import 'package:flutter/material.dart';
import 'theme.dart';
import 'widgets/app_header.dart';
import 'screens/profile_screen.dart';
import 'screens/card_screen.dart';
import 'screens/security_screen.dart';
import 'screens/processing_screen.dart';

/// Holds the 4-step flow and the shared gradient header.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int step = 0; // 0..3

  static const _meta = [
    _StepMeta('Customer Profile', '01 / 04 • PROFILE', 'UNOFFICIAL DEMO', false),
    _StepMeta('Card Showcase', '02 / 04 • CARD UI', 'UNOFFICIAL DEMO', false),
    _StepMeta('Security Shield', '03 / 04 • ACCESS CODE', 'UNOFFICIAL DEMO', false),
    _StepMeta('Visual Processing', '04 / 04 • PROCESSING', 'DEMO MODE', true),
  ];

  void goTo(int s) {
    if (s < 0) s = 0;
    if (s > 3) s = 3;
    setState(() => step = s);
  }

  @override
  Widget build(BuildContext context) {
    final m = _meta[step];
    final screens = [
      ProfileScreen(onContinue: () => goTo(1)),
      CardScreen(onContinue: () => goTo(2)),
      SecurityScreen(onContinue: () => goTo(3)),
      ProcessingScreen(onRestart: () => goTo(0)),
    ];

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            AppHeader(
              title: m.title,
              stepLabel: m.step,
              badge: m.badge,
              demoMode: m.demo,
              activeSegment: step,
              showBack: step > 0,
              onBack: () => goTo(step - 1),
            ),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                child: KeyedSubtree(
                  key: ValueKey(step),
                  child: screens[step],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StepMeta {
  final String title, step, badge;
  final bool demo;
  const _StepMeta(this.title, this.step, this.badge, this.demo);
}
