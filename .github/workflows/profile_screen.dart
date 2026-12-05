import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme.dart';
import '../widgets/app_header.dart';

/// Step 1 — Customer Profile form (all fields manual, incl. Date of Birth).
class ProfileScreen extends StatefulWidget {
  final VoidCallback onContinue;
  const ProfileScreen({super.key, required this.onContinue});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final name = TextEditingController();
  final mobile = TextEditingController();
  final cif = TextEditingController();
  final dob = TextEditingController();

  @override
  void dispose() {
    name.dispose();
    mobile.dispose();
    cif.dispose();
    dob.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 28),
      children: [
        LabeledField(
          label: 'Full Name',
          child: ClearableField(
            controller: name,
            icon: Icons.person_outline,
            hint: 'Enter sample full name',
          ),
        ),
        LabeledField(
          label: 'Mobile Number',
          child: ClearableField(
            controller: mobile,
            icon: Icons.smartphone,
            hint: '10-digit sample number',
            keyboardType: TextInputType.number,
            maxLength: 10,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          ),
        ),
        LabeledField(
          label: 'CIF / Customer ID',
          child: ClearableField(
            controller: cif,
            icon: Icons.badge_outlined,
            hint: 'e.g. CIF-4092',
          ),
        ),
        LabeledField(
          label: 'Date of Birth',
          child: ClearableField(
            controller: dob,
            icon: Icons.calendar_today,
            hint: 'DD/MM/YYYY (Optional)',
            keyboardType: TextInputType.number,
            maxLength: 10,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              _DateInputFormatter(),
            ],
          ),
        ),
        const SizedBox(height: 22),
        PrimaryButton(label: 'CONTINUE', onTap: widget.onContinue),
      ],
    );
  }
}

/// Auto-inserts slashes to render digits as DD/MM/YYYY while typing.
class _DateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final d = newValue.text.replaceAll(RegExp(r'\D'), '');
    final digits = d.length > 8 ? d.substring(0, 8) : d;
    final b = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i == 2 || i == 4) b.write('/');
      b.write(digits[i]);
    }
    final text = b.toString();
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

/// A rounded text field with a leading icon and an inline clear (×) button.
class ClearableField extends StatefulWidget {
  final TextEditingController controller;
  final IconData icon;
  final String hint;
  final TextInputType? keyboardType;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;
  final bool obscure;

  const ClearableField({
    super.key,
    required this.controller,
    required this.icon,
    required this.hint,
    this.keyboardType,
    this.maxLength,
    this.inputFormatters,
    this.obscure = false,
  });

  @override
  State<ClearableField> createState() => _ClearableFieldState();
}

class _ClearableFieldState extends State<ClearableField> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(() => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    final hasText = widget.controller.text.isNotEmpty;
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.field,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.line, width: 1.5),
      ),
      child: Row(
        children: [
          Icon(widget.icon, size: 18, color: const Color(0xFF7B8AAD)),
          const SizedBox(width: 9),
          Expanded(
            child: TextField(
              controller: widget.controller,
              keyboardType: widget.keyboardType,
              maxLength: widget.maxLength,
              inputFormatters: widget.inputFormatters,
              obscureText: widget.obscure,
              decoration: InputDecoration(
                counterText: '',
                border: InputBorder.none,
                isCollapsed: true,
                hintText: widget.hint,
                hintStyle: const TextStyle(color: AppColors.muted, fontSize: 15),
              ),
              style: const TextStyle(fontSize: 15, color: AppColors.ink),
            ),
          ),
          if (hasText)
            GestureDetector(
              onTap: () => widget.controller.clear(),
              child: Container(
                width: 20,
                height: 20,
                decoration: const BoxDecoration(
                    color: Color(0xFFDFE4F0), shape: BoxShape.circle),
                child: const Icon(Icons.close, size: 13, color: Color(0xFF5B6A8C)),
              ),
            ),
        ],
      ),
    );
  }
}
