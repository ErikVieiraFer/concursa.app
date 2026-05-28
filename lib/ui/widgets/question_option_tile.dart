import 'package:flutter/material.dart';

enum OptionState { idle, selected, correct, incorrect }

class QuestionOptionTile extends StatelessWidget {
  final int index;
  final String text;
  final OptionState state;
  final Color subjectColor;
  final Color subjectBg;
  final VoidCallback? onTap;

  const QuestionOptionTile({
    super.key,
    required this.index,
    required this.text,
    required this.state,
    required this.subjectColor,
    required this.subjectBg,
    this.onTap,
  });

  String get _letter => String.fromCharCode(65 + index); // A, B, C, D, E

  @override
  Widget build(BuildContext context) {
    final (bg, border, color, icon) = switch (state) {
      OptionState.correct => (
          const Color(0xFFDCFCE7),
          const Color(0xFF16A34A),
          const Color(0xFF15803D),
          Icons.check,
        ),
      OptionState.incorrect => (
          const Color(0xFFFEE2E2),
          const Color(0xFFDC2626),
          const Color(0xFFB91C1C),
          Icons.close,
        ),
      OptionState.selected => (subjectBg, subjectColor, subjectColor, null),
      OptionState.idle => (
          const Color(0xFFF8FAFC),
          const Color(0xFFE2E8F0),
          const Color(0xFF1E293B),
          null,
        ),
    };

    return GestureDetector(
      onTap: state == OptionState.idle ? onTap : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: bg,
          border: Border.all(color: border, width: state == OptionState.selected ? 2 : 1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$_letter  ',
              style: TextStyle(
                  fontWeight: FontWeight.w700, color: color, fontSize: 14),
            ),
            Expanded(
              child: Text(text,
                  style: TextStyle(
                      fontSize: 13.5,
                      color: color,
                      height: 1.6)),
            ),
            if (icon != null)
              Icon(icon, color: color, size: 18),
          ],
        ),
      ),
    );
  }
}
