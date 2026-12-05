import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/app_header.dart';

/// Visual-only access panel. It does not accept, store, or transmit a code.
class SecurityScreen extends StatelessWidget {
  final VoidCallback onContinue;
  const SecurityScreen({super.key, required this.onContinue});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 28),
      children: [
        Center(child: Icon(Icons.shield, size: 96, color: AppColors.blue.withOpacity(.9))),
        const SizedBox(height: 16),
        Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            decoration: BoxDecoration(color: const Color(0xFFEEF2FB), borderRadius: BorderRadius.circular(20)),
            child: const Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.lock_outline, size: 14, color: Color(0xFF36447A)),
              SizedBox(width: 7),
              Text('DEMO ACCESS PREVIEW', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: Color(0xFF36447A))),
            ]),
          ),
        ),
        const SizedBox(height: 18),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(4, (_) =>
          Container(width: 46, height: 46, margin: const EdgeInsets.symmetric(horizontal: 7),
            alignment: Alignment.center, decoration: BoxDecoration(color: AppColors.field, borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.line, width: 1.5)),
            child: const Icon(Icons.circle, size: 10, color: Color(0xFF33406A)),
          ),
        )),
        const SizedBox(height: 18),
        GridView.count(
          crossAxisCount: 3, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 1.75,
          children: ['1','2','3','4','5','6','7','8','9','DEMO','0','PREVIEW'].map((v) =>
            Container(height: 56, alignment: Alignment.center,
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(13),
                border: Border.all(color: AppColors.line, width: 1.5)),
              child: Text(v, style: TextStyle(fontSize: v.length == 1 ? 21 : 12,
                fontWeight: FontWeight.w700, color: AppColors.ink)),
            ),
          ).toList(),
        ),
        const SizedBox(height: 22),
        PrimaryButton(label: 'CONTINUE', onTap: onContinue),
      ],
    );
  }
}
