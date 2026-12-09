/// Represents a portfolio project displayed as a Bounty Poster card.
class ProjectItem {
  final String id;
  final String category;
  final String bounty;
  final String title;
  final String impact;
  final String description;
  final List<String> technologies;
  final String? androidUrl;
  final String? iosUrl;
  final String? githubUrl;
  final int order;

  const ProjectItem({
    required this.id,
    required this.category,
    required this.bounty,
    required this.title,
    required this.impact,
    required this.description,
    required this.technologies,
    this.androidUrl,
    this.iosUrl,
    this.githubUrl,
    required this.order,
  });

  static const List<String> categoryOptions = ['flutter', 'android', 'web', 'other'];

  factory ProjectItem.fromMap(String id, Map<String, dynamic> map) {
    final rawTech = map['technologies'];
    final technologies = rawTech is Iterable
        ? rawTech.map((e) => e.toString()).where((e) => e.isNotEmpty).toList()
        : <String>[];

    String? optionalUrl(dynamic value) {
      final s = value?.toString().trim() ?? '';
      return s.isEmpty ? null : s;
    }

    return ProjectItem(
      id: id,
      category: (map['category'] ?? 'flutter').toString(),
      bounty: (map['bounty'] ?? '').toString(),
      title: (map['title'] ?? '').toString(),
      impact: (map['impact'] ?? '').toString(),
      description: (map['description'] ?? '').toString(),
      technologies: technologies,
      androidUrl: optionalUrl(map['androidUrl']),
      iosUrl: optionalUrl(map['iosUrl']),
      githubUrl: optionalUrl(map['githubUrl']),
      order: (map['order'] is num) ? (map['order'] as num).toInt() : 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'category': category,
      'bounty': bounty,
      'title': title,
      'impact': impact,
      'description': description,
      'technologies': technologies,
      'androidUrl': androidUrl,
      'iosUrl': iosUrl,
      'githubUrl': githubUrl,
      'order': order,
    };
  }

  ProjectItem copyWith({
    String? id,
    String? category,
    String? bounty,
    String? title,
    String? impact,
    String? description,
    List<String>? technologies,
    String? androidUrl,
    String? iosUrl,
    String? githubUrl,
    int? order,
  }) {
    return ProjectItem(
      id: id ?? this.id,
      category: category ?? this.category,
      bounty: bounty ?? this.bounty,
      title: title ?? this.title,
      impact: impact ?? this.impact,
      description: description ?? this.description,
      technologies: technologies ?? this.technologies,
      androidUrl: androidUrl ?? this.androidUrl,
      iosUrl: iosUrl ?? this.iosUrl,
      githubUrl: githubUrl ?? this.githubUrl,
      order: order ?? this.order,
    );
  }
}
