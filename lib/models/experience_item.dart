import 'package:flutter/material.dart';

/// Represents a work experience milestone displayed on the Grand Line timeline.
class ExperienceItem {
  final String id;
  final String role;
  final String company;
  final String duration;
  final bool isCurrent;
  final String iconKey;
  final List<String> bullets;
  final int order;

  const ExperienceItem({
    required this.id,
    required this.role,
    required this.company,
    required this.duration,
    required this.isCurrent,
    required this.iconKey,
    required this.bullets,
    required this.order,
  });

  /// Supported icon keys for Firestore storage and admin dropdown selection.
  static const Map<String, IconData> iconOptions = {
    'navigation': Icons.navigation_outlined,
    'explore': Icons.explore_outlined,
    'anchor': Icons.anchor_rounded,
    'work': Icons.work_outline_rounded,
    'code': Icons.code_rounded,
    'rocket': Icons.rocket_launch_outlined,
    'compass': Icons.compass_calibration_outlined,
  };

  IconData get icon => iconOptions[iconKey] ?? Icons.work_outline_rounded;

  factory ExperienceItem.fromMap(String id, Map<String, dynamic> map) {
    final rawBullets = map['bullets'];
    final bullets = rawBullets is Iterable
        ? rawBullets.map((e) => e.toString()).where((e) => e.isNotEmpty).toList()
        : <String>[];

    return ExperienceItem(
      id: id,
      role: (map['role'] ?? '').toString(),
      company: (map['company'] ?? '').toString(),
      duration: (map['duration'] ?? '').toString(),
      isCurrent: map['isCurrent'] == true,
      iconKey: (map['iconKey'] ?? 'work').toString(),
      bullets: bullets,
      order: (map['order'] is num) ? (map['order'] as num).toInt() : 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'role': role,
      'company': company,
      'duration': duration,
      'isCurrent': isCurrent,
      'iconKey': iconKey,
      'bullets': bullets,
      'order': order,
    };
  }

  ExperienceItem copyWith({
    String? id,
    String? role,
    String? company,
    String? duration,
    bool? isCurrent,
    String? iconKey,
    List<String>? bullets,
    int? order,
  }) {
    return ExperienceItem(
      id: id ?? this.id,
      role: role ?? this.role,
      company: company ?? this.company,
      duration: duration ?? this.duration,
      isCurrent: isCurrent ?? this.isCurrent,
      iconKey: iconKey ?? this.iconKey,
      bullets: bullets ?? this.bullets,
      order: order ?? this.order,
    );
  }
}
