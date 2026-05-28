import 'package:flutter/material.dart';

class SubjectData {
  final String id;
  final String name;
  final Color color;
  final Color background;
  final IconData icon;
  final int examWeight; // number of questions in the exam

  const SubjectData({
    required this.id,
    required this.name,
    required this.color,
    required this.background,
    required this.icon,
    required this.examWeight,
  });
}

class AppSubjects {
  static const List<SubjectData> all = [
    SubjectData(
      id: 'pt',
      name: 'Língua Portuguesa',
      color: Color(0xFF1D4ED8),
      background: Color(0xFFDBEAFE),
      icon: Icons.menu_book_outlined,
      examWeight: 15,
    ),
    SubjectData(
      id: 'log',
      name: 'Raciocínio Lógico',
      color: Color(0xFF15803D),
      background: Color(0xFFDCFCE7),
      icon: Icons.calculate_outlined,
      examWeight: 5,
    ),
    SubjectData(
      id: 'leg',
      name: 'Legislação MPES + Ética',
      color: Color(0xFFB45309),
      background: Color(0xFFFEF3C7),
      icon: Icons.balance_outlined,
      examWeight: 10,
    ),
    SubjectData(
      id: 'dir',
      name: 'Dir. Constitucional + Adm.',
      color: Color(0xFF6D28D9),
      background: Color(0xFFEDE9FE),
      icon: Icons.account_balance_outlined,
      examWeight: 15,
    ),
    SubjectData(
      id: 'adm',
      name: 'Administração Pública',
      color: Color(0xFF065F46),
      background: Color(0xFFD1FAE5),
      icon: Icons.business_outlined,
      examWeight: 15,
    ),
  ];

  static SubjectData? findById(String id) =>
      all.where((s) => s.id == id).firstOrNull;
}
