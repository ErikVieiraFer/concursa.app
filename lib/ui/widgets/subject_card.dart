import 'package:flutter/material.dart';
import '../../core/constants/subjects.dart';

class SubjectCard extends StatelessWidget {
  final SubjectData subject;
  final int? totalAnswered;
  final int? totalCorrect;
  final VoidCallback onBankTap;
  final VoidCallback onAITap;

  const SubjectCard({
    super.key,
    required this.subject,
    this.totalAnswered,
    this.totalCorrect,
    required this.onBankTap,
    required this.onAITap,
  });

  int get _accuracyPercent {
    if (totalAnswered == null || totalAnswered == 0) return 0;
    return ((totalCorrect ?? 0) / totalAnswered! * 100).round();
  }

  bool get _hasStat => (totalAnswered ?? 0) > 0;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: subject.background,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(subject.icon, color: subject.color, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(subject.name,
                          style: const TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 14)),
                      Text(
                        '${subject.examWeight}q na prova${_hasStat ? ' · $_accuracyPercent% acerto' : ' · não praticado'}',
                        style: const TextStyle(
                            fontSize: 12, color: Color(0xFF94A3B8)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (_hasStat) ...[
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(3),
                child: LinearProgressIndicator(
                  value: _accuracyPercent / 100,
                  backgroundColor: const Color(0xFFF1F5F9),
                  valueColor: AlwaysStoppedAnimation(subject.color),
                  minHeight: 5,
                ),
              ),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onBankTap,
                    icon: const Icon(Icons.list_alt, size: 16),
                    label: const Text('Banco fixo'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: onAITap,
                    icon: const Icon(Icons.auto_awesome, size: 16),
                    label: const Text('Gerar IA'),
                    style: FilledButton.styleFrom(
                      backgroundColor: subject.background,
                      foregroundColor: subject.color,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
