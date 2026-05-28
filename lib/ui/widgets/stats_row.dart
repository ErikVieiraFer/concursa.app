import 'package:flutter/material.dart';

class StatsRow extends StatelessWidget {
  final int totalQuestions;
  final int accuracyPercent;
  final bool studiedToday;

  const StatsRow({
    super.key,
    required this.totalQuestions,
    required this.accuracyPercent,
    required this.studiedToday,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _StatCard(value: '$totalQuestions', label: 'questões'),
        const SizedBox(width: 8),
        _StatCard(
          value: totalQuestions > 0 ? '$accuracyPercent%' : '–',
          label: '% acerto',
          valueColor: totalQuestions > 0
              ? (accuracyPercent >= 60 ? const Color(0xFF15803D) : const Color(0xFFB45309))
              : null,
        ),
        const SizedBox(width: 8),
        _StatCard(
          value: studiedToday ? '✓' : '○',
          label: 'hoje',
          valueColor: studiedToday ? const Color(0xFF15803D) : const Color(0xFFDC2626),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final Color? valueColor;

  const _StatCard({required this.value, required this.label, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: valueColor ?? const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(fontSize: 11, color: Color(0xFF94A3B8)),
            ),
          ],
        ),
      ),
    );
  }
}
