/// Represents a technical skill pill in the Devil Fruit Stack card.
class SkillItem {
  final String id;
  final String label;
  final String group; // 'paramecia' | 'logia'
  final String style; // 'gold' | 'parchment' | 'crimson' | 'navy'
  final int order;

  const SkillItem({
    required this.id,
    required this.label,
    required this.group,
    required this.style,
    required this.order,
  });

  static const List<String> groupOptions = ['paramecia', 'logia'];
  static const List<String> styleOptions = [
    'gold',
    'parchment',
    'crimson',
    'navy',
  ];

  factory SkillItem.fromMap(String id, Map<String, dynamic> map) {
    return SkillItem(
      id: id,
      label: (map['label'] ?? '').toString(),
      group: (map['group'] ?? 'paramecia').toString(),
      style: (map['style'] ?? 'gold').toString(),
      order: (map['order'] is num) ? (map['order'] as num).toInt() : 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {'label': label, 'group': group, 'style': style, 'order': order};
  }

  SkillItem copyWith({
    String? id,
    String? label,
    String? group,
    String? style,
    int? order,
  }) {
    return SkillItem(
      id: id ?? this.id,
      label: label ?? this.label,
      group: group ?? this.group,
      style: style ?? this.style,
      order: order ?? this.order,
    );
  }
}

/// Represents a discipline row in the Haki Mastery Tiers card.
class HakiTierItem {
  final String id;
  final String badge;
  final String tierStyle; // 'purple' | 'crimson' | 'gold'
  final String title;
  final String description;
  final int order;

  const HakiTierItem({
    required this.id,
    required this.badge,
    required this.tierStyle,
    required this.title,
    required this.description,
    required this.order,
  });

  static const List<String> tierStyleOptions = ['purple', 'crimson', 'gold'];

  factory HakiTierItem.fromMap(String id, Map<String, dynamic> map) {
    return HakiTierItem(
      id: id,
      badge: (map['badge'] ?? '').toString(),
      tierStyle: (map['tierStyle'] ?? 'gold').toString(),
      title: (map['title'] ?? '').toString(),
      description: (map['description'] ?? '').toString(),
      order: (map['order'] is num) ? (map['order'] as num).toInt() : 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'badge': badge,
      'tierStyle': tierStyle,
      'title': title,
      'description': description,
      'order': order,
    };
  }

  HakiTierItem copyWith({
    String? id,
    String? badge,
    String? tierStyle,
    String? title,
    String? description,
    int? order,
  }) {
    return HakiTierItem(
      id: id ?? this.id,
      badge: badge ?? this.badge,
      tierStyle: tierStyle ?? this.tierStyle,
      title: title ?? this.title,
      description: description ?? this.description,
      order: order ?? this.order,
    );
  }
}
