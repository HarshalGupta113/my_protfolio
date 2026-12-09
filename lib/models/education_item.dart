import 'package:flutter/material.dart';

/// Represents an education entry displayed in the Training Arc section.
class EducationItem {
  final String id;
  final String badgeLabel;
  final bool highlight;
  final String year;
  final String degree;
  final String institute;
  final String gradeLabel;
  final String iconKey;
  final int order;

  const EducationItem({
    required this.id,
    required this.badgeLabel,
    required this.highlight,
    required this.year,
    required this.degree,
    required this.institute,
    required this.gradeLabel,
    required this.iconKey,
    required this.order,
  });

  static const Map<String, IconData> iconOptions = {
    'school': Icons.school_outlined,
    'verified': Icons.verified_outlined,
    'book': Icons.menu_book_outlined,
    'award': Icons.workspace_premium_outlined,
  };

  IconData get icon => iconOptions[iconKey] ?? Icons.school_outlined;

  factory EducationItem.fromMap(String id, Map<String, dynamic> map) {
    return EducationItem(
      id: id,
      badgeLabel: (map['badgeLabel'] ?? '').toString(),
      highlight: map['highlight'] == true,
      year: (map['year'] ?? '').toString(),
      degree: (map['degree'] ?? '').toString(),
      institute: (map['institute'] ?? '').toString(),
      gradeLabel: (map['gradeLabel'] ?? '').toString(),
      iconKey: (map['iconKey'] ?? 'school').toString(),
      order: (map['order'] is num) ? (map['order'] as num).toInt() : 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'badgeLabel': badgeLabel,
      'highlight': highlight,
      'year': year,
      'degree': degree,
      'institute': institute,
      'gradeLabel': gradeLabel,
      'iconKey': iconKey,
      'order': order,
    };
  }

  EducationItem copyWith({
    String? id,
    String? badgeLabel,
    bool? highlight,
    String? year,
    String? degree,
    String? institute,
    String? gradeLabel,
    String? iconKey,
    int? order,
  }) {
    return EducationItem(
      id: id ?? this.id,
      badgeLabel: badgeLabel ?? this.badgeLabel,
      highlight: highlight ?? this.highlight,
      year: year ?? this.year,
      degree: degree ?? this.degree,
      institute: institute ?? this.institute,
      gradeLabel: gradeLabel ?? this.gradeLabel,
      iconKey: iconKey ?? this.iconKey,
      order: order ?? this.order,
    );
  }
}
