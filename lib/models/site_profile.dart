/// Represents a single stat bar in the About "Captain's Stats" panel.
class CaptainStat {
  final String label;
  final int percent;

  const CaptainStat({required this.label, required this.percent});

  double get fraction => (percent.clamp(0, 100)) / 100.0;

  factory CaptainStat.fromMap(Map<String, dynamic> map) {
    return CaptainStat(
      label: (map['label'] ?? '').toString(),
      percent: (map['percent'] is num) ? (map['percent'] as num).toInt() : 80,
    );
  }

  Map<String, dynamic> toMap() => {'label': label, 'percent': percent};
}

/// Represents the site-wide profile, hero, about, and contact settings
/// stored in `site_config/profile`.
class SiteProfile {
  // Hero / Wanted Poster
  final String posterName;
  final String bounty;
  final String division;
  final String statusBadge;
  final String headline;
  final String subheadline;
  final String stat1Value;
  final String stat1Label;
  final String stat2Value;
  final String stat2Label;
  final String stat3Value;
  final String stat3Label;

  // About
  final List<String> aboutRoles;
  final String aboutTitle;
  final String aboutBioPrimary;
  final String aboutBioSecondary;
  final String homePort;
  final List<CaptainStat> captainStats;

  // Contact & Socials
  final String email;
  final String githubUrl;
  final String linkedinUrl;
  final String resumeUrl;
  final String contactHeadline;
  final String contactSubtext;

  const SiteProfile({
    required this.posterName,
    required this.bounty,
    required this.division,
    required this.statusBadge,
    required this.headline,
    required this.subheadline,
    required this.stat1Value,
    required this.stat1Label,
    required this.stat2Value,
    required this.stat2Label,
    required this.stat3Value,
    required this.stat3Label,
    required this.aboutRoles,
    required this.aboutTitle,
    required this.aboutBioPrimary,
    required this.aboutBioSecondary,
    required this.homePort,
    required this.captainStats,
    required this.email,
    required this.githubUrl,
    required this.linkedinUrl,
    required this.resumeUrl,
    required this.contactHeadline,
    required this.contactSubtext,
  });

  static const SiteProfile defaults = SiteProfile(
    posterName: 'HARSHAL GUPTA',
    bounty: '฿ 1,500,000,000-',
    division: 'MARINE HQ · SOFTWARE & FLUTTER DIVISION',
    statusBadge: 'SET SAIL FOR PRODUCTION',
    headline: 'Flutter & Full-Stack Navigator',
    subheadline:
        'I build fast, cross-platform Flutter apps and resilient backends built to weather any storm on the Grand Line. From pixel-accurate mobile UI to production releases on Google Play & the App Store.',
    stat1Value: '2+ Yrs',
    stat1Label: 'VOYAGE TIME',
    stat2Value: '4+',
    stat2Label: 'APPS SHIPPED',
    stat3Value: '99.8%',
    stat3Label: 'CRASH-FREE',
    aboutRoles: [
      'Flutter & Dart Specialist',
      'Cross-Platform Navigator',
      'Mobile UI/UX Craftsman',
      'Android & REST API Builder',
    ],
    aboutTitle:
        'Charting clean architecture from mobile screens to cloud backends.',
    aboutBioPrimary:
        "I'm Harshal Naresh Gupta — a Flutter Developer and Software Engineer with a Master of Computer Application (MCA, 2025) from Guru Nanak Institute of Management Studies, Mumbai. Just as Nami charts unpredictable Grand Line currents, I turn product requirements into reliable, high-frame-rate mobile apps.",
    aboutBioSecondary:
        'From shipping production Flutter apps as a Software Engineer at Enpointe Global to building mobile experiences at Inovec, I focus on clean state management, REST API integrations, Agile delivery, and thorough unit testing.',
    homePort: 'Mumbai · Remote Ready',
    captainStats: [
      CaptainStat(label: 'Flutter & Dart Mastery', percent: 92),
      CaptainStat(label: 'REST APIs & Firebase', percent: 88),
      CaptainStat(label: 'UI Craft & Android', percent: 90),
    ],
    email: 'harshalgupta113@gmail.com',
    githubUrl: 'https://github.com/harshalgupta113',
    linkedinUrl: 'https://www.linkedin.com/in/harshal-g-510624136/',
    resumeUrl: '',
    contactHeadline: 'Hail the Ship Directly',
    contactSubtext:
        'Recruiting a Flutter & Software Navigator or planning an ambitious voyage? Drop a bottle-mail scroll or signal me directly.',
  );

  factory SiteProfile.fromMap(Map<String, dynamic> map) {
    String str(String key, String fallback) {
      final v = map[key]?.toString().trim() ?? '';
      return v.isEmpty ? fallback : v;
    }

    final rawRoles = map['aboutRoles'];
    final roles = rawRoles is Iterable
        ? rawRoles.map((e) => e.toString()).where((e) => e.isNotEmpty).toList()
        : <String>[];

    final rawStats = map['captainStats'];
    final stats = rawStats is Iterable
        ? rawStats
              .whereType<Map>()
              .map((e) => CaptainStat.fromMap(Map<String, dynamic>.from(e)))
              .toList()
        : <CaptainStat>[];

    return SiteProfile(
      posterName: str('posterName', defaults.posterName),
      bounty: str('bounty', defaults.bounty),
      division: str('division', defaults.division),
      statusBadge: str('statusBadge', defaults.statusBadge),
      headline: str('headline', defaults.headline),
      subheadline: str('subheadline', defaults.subheadline),
      stat1Value: str('stat1Value', defaults.stat1Value),
      stat1Label: str('stat1Label', defaults.stat1Label),
      stat2Value: str('stat2Value', defaults.stat2Value),
      stat2Label: str('stat2Label', defaults.stat2Label),
      stat3Value: str('stat3Value', defaults.stat3Value),
      stat3Label: str('stat3Label', defaults.stat3Label),
      aboutRoles: roles.isEmpty ? defaults.aboutRoles : roles,
      aboutTitle: str('aboutTitle', defaults.aboutTitle),
      aboutBioPrimary: str('aboutBioPrimary', defaults.aboutBioPrimary),
      aboutBioSecondary: str('aboutBioSecondary', defaults.aboutBioSecondary),
      homePort: str('homePort', defaults.homePort),
      captainStats: stats.isEmpty ? defaults.captainStats : stats,
      email: str('email', defaults.email),
      githubUrl: str('githubUrl', defaults.githubUrl),
      linkedinUrl: str('linkedinUrl', defaults.linkedinUrl),
      resumeUrl: (map['resumeUrl'] ?? '').toString().trim(),
      contactHeadline: str('contactHeadline', defaults.contactHeadline),
      contactSubtext: str('contactSubtext', defaults.contactSubtext),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'posterName': posterName,
      'bounty': bounty,
      'division': division,
      'statusBadge': statusBadge,
      'headline': headline,
      'subheadline': subheadline,
      'stat1Value': stat1Value,
      'stat1Label': stat1Label,
      'stat2Value': stat2Value,
      'stat2Label': stat2Label,
      'stat3Value': stat3Value,
      'stat3Label': stat3Label,
      'aboutRoles': aboutRoles,
      'aboutTitle': aboutTitle,
      'aboutBioPrimary': aboutBioPrimary,
      'aboutBioSecondary': aboutBioSecondary,
      'homePort': homePort,
      'captainStats': captainStats.map((s) => s.toMap()).toList(),
      'email': email,
      'githubUrl': githubUrl,
      'linkedinUrl': linkedinUrl,
      'resumeUrl': resumeUrl,
      'contactHeadline': contactHeadline,
      'contactSubtext': contactSubtext,
    };
  }
}
