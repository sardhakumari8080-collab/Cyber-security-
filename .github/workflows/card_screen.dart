import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/app_header.dart';

/// Static sample card showcase. No payment-card details are requested or stored.
class CardScreen extends StatelessWidget {
  final VoidCallback onContinue;
  const CardScreen({super.key, required this.onContinue});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 28),
      children: [
        Container(
          height: 210, padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
              colors: [Color(0xFF13275E), Color(0xFF2B4AA0), Color(0xFF0D1C45)]),
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [BoxShadow(color: Color(0x4D101E46), blurRadius: 30, offset: Offset(0, 14))],
          ),
          child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Align(alignment: Alignment.topRight, child: Text('DEMO ONLY', style: TextStyle(color: Colors.white70, fontSize: 9, fontWeight: FontWeight.w800))),
            SizedBox(height: 18),
            Icon(Icons.memory, color: Color(0xFFE4C36E), size: 38),
            SizedBox(height: 24),
            Text('••••  ••••  ••••  0000', style: TextStyle(color: Colors.white, fontSize: 21, letterSpacing: 2, fontWeight: FontWeight.w800)),
            Spacer(),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('SAMPLE HOLDER', style: TextStyle(color: Colors.white70, fontSize: 8, fontWeight: FontWeight.w700, letterSpacing: 1)),
                SizedBox(height: 3), Text('DEMO USER', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700)),
              ]),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text('SAMPLE DATE', style: TextStyle(color: Colors.white70, fontSize: 8, fontWeight: FontWeight.w700, letterSpacing: 1)),
                SizedBox(height: 3), Text('MM/YY', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w800)),
              ]),
            ]),
          ]),
        ),
        const SizedBox(height: 18),
        Container(padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: AppColors.field, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.line)),
          child: const Row(children: [
            Icon(Icons.info_outline, color: AppColors.blue2), SizedBox(width: 10),
            Expanded(child: Text('Sample visual card only. Do not enter real card, security, or banking details.',
              style: TextStyle(color: AppColors.ink, fontSize: 13, height: 1.4))),
          ]),
        ),
        const SizedBox(height: 22),
        PrimaryButton(label: 'CONTINUE', onTap: onContinue),
      ],
    );
  }
}
