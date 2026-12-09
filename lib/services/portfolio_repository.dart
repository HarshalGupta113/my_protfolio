import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../models/education_item.dart';
import '../models/experience_item.dart';
import '../models/project_item.dart';
import '../models/site_profile.dart';
import '../models/skill_item.dart';

/// Central data service for portfolio content backed by Cloud Firestore,
/// with automatic fallback to local defaults when Firebase is not yet configured
/// or the Firestore collections are empty.
class PortfolioRepository {
  PortfolioRepository._();
  static final PortfolioRepository instance = PortfolioRepository._();

  static const String experiencesCollection = 'experiences';
  static const String projectsCollection = 'projects';
  static const String educationCollection = 'education';
  static const String skillsCollection = 'skills';
  static const String hakiTiersCollection = 'haki_tiers';
  static const String siteConfigCollection = 'site_config';
  static const String profileDocId = 'profile';

  bool get isFirebaseReady => Firebase.apps.isNotEmpty;

  FirebaseFirestore get _db => FirebaseFirestore.instance;

  /// Fallback experiences used when Firebase is unconfigured or empty.
  static const List<ExperienceItem> defaultExperiences = [
    ExperienceItem(
      id: 'default_exp_1',
      role: 'Software Engineer',
      company: 'Enpointe Global · Full-time',
      duration: 'Sep 2025 — Present',
      isCurrent: true,
      iconKey: 'navigation',
      order: 0,
      bullets: [
        'Developed cross-platform mobile apps using Flutter and Dart, integrating REST APIs and third-party services',
        'Collaborated with designers and backend teams to implement UI/UX designs and ship production releases',
        'Optimized app performance, conducted unit testing, and participated in Agile delivery cycles',
      ],
    ),
    ExperienceItem(
      id: 'default_exp_2',
      role: 'Flutter Developer Intern',
      company: 'Enpointe Global · Andheri West (On-site)',
      duration: 'Feb 2025 — Aug 2025',
      isCurrent: false,
      iconKey: 'explore',
      order: 1,
      bullets: [
        'Built cross-platform mobile features with Flutter & Dart during a 7-month on-site internship',
        'Integrated REST APIs, collaborated on UI/UX implementation, and maintained app stability via unit testing',
      ],
    ),
    ExperienceItem(
      id: 'default_exp_3',
      role: 'Software Engineer Intern',
      company: 'Inovec',
      duration: 'Dec 2022 — Feb 2023',
      isCurrent: false,
      iconKey: 'anchor',
      order: 2,
      bullets: [
        'Designed and built advanced applications and collaborated on defining and deploying new features',
        'Integrated external APIs for enhanced functionality',
        'Conducted unit testing for robustness and worked on bug fixes and performance improvements',
      ],
    ),
  ];

  /// Fallback projects used when Firebase is unconfigured or empty.
  static const List<ProjectItem> defaultProjects = [
    ProjectItem(
      id: 'default_proj_1',
      category: 'flutter',
      bounty: 'WANTED · ฿ 450,000,000',
      title: 'My YRF — Employee Management System',
      impact: 'Play Store & App Store',
      description:
          'Comprehensive HRMS mobile app for Yash Raj Films providing attendance tracking, leave management, digital HR services, and real-time push notifications across Android & iOS.',
      technologies: ['Flutter', 'Dart', 'REST API', 'Firebase'],
      androidUrl:
          'https://play.google.com/store/apps/details?id=com.yashrajfilms.hrms&hl=en_IN',
      iosUrl: 'https://apps.apple.com/in/app/my-yrf/id6749893849',
      githubUrl: null,
      order: 0,
    ),
    ProjectItem(
      id: 'default_proj_2',
      category: 'flutter',
      bounty: 'WANTED · ฿ 380,000,000',
      title: 'Novo Cinemas — Movie Booking App',
      impact: 'Live Production App',
      description:
          'Feature-rich cinema ticket booking app for Novo Cinemas and Grand Cinema chains with interactive seat selection, showtimes, payment gateways, and loyalty rewards.',
      technologies: ['Flutter', 'Dart', 'Payments', 'REST API'],
      androidUrl:
          'https://play.google.com/store/apps/details?id=com.grandcinema.gcapp.screens&hl=en_IN',
      iosUrl: 'https://apps.apple.com/in/app/novo-cinemas/id363121411',
      githubUrl: null,
      order: 1,
    ),
    ProjectItem(
      id: 'default_proj_3',
      category: 'android',
      bounty: 'WANTED · ฿ 210,000,000',
      title: 'Fitness Tracker App',
      impact: 'Android Fitness API',
      description:
          'Native Android app built with Kotlin to track daily step counts, integrate Android Fitness APIs, and calculate BMI with personalized health suggestions.',
      technologies: ['Kotlin', 'Android', 'Fitness APIs', 'BMI'],
      androidUrl: null,
      iosUrl: null,
      githubUrl: 'https://github.com/harshalgupta113',
      order: 2,
    ),
    ProjectItem(
      id: 'default_proj_4',
      category: 'flutter',
      bounty: 'WANTED · ฿ 180,000,000',
      title: 'Flutter Movie Explorer',
      impact: 'TMDb API Client',
      description:
          'Flutter application powered by the TMDb API to browse trending movies and TV shows with responsive layouts, clean navigation, and state management.',
      technologies: ['Flutter', 'Dart', 'TMDb API', 'State Mgmt'],
      androidUrl: null,
      iosUrl: null,
      githubUrl: 'https://github.com/harshalgupta113',
      order: 3,
    ),
  ];

  static const List<EducationItem> defaultEducation = [
    EducationItem(
      id: 'default_edu_1',
      badgeLabel: 'Academic Scroll',
      highlight: true,
      year: '2025',
      degree: 'Master of Computer Application (MCA)',
      institute:
          'Guru Nanak Institute of Management Studies, Mumbai — Completed advanced coursework in mobile computing, software engineering, and distributed systems.',
      gradeLabel: 'Sem I: 8.57 · Sem II: 8.36 · Sem III: 8.2',
      iconKey: 'school',
      order: 0,
    ),
    EducationItem(
      id: 'default_edu_2',
      badgeLabel: 'Grand Line Trials',
      highlight: false,
      year: '2022',
      degree: 'Bachelors in Computer Science',
      institute:
          'N.G Acharya D.K Marathe College — Built strong foundations in Data Structures, Algorithms, Databases, and Object-Oriented Programming.',
      gradeLabel: '7.98 CGPI · First Class',
      iconKey: 'verified',
      order: 1,
    ),
  ];

  static const List<SkillItem> defaultSkills = [
    SkillItem(
      id: 'default_skill_1',
      label: 'Flutter',
      group: 'paramecia',
      style: 'gold',
      order: 0,
    ),
    SkillItem(
      id: 'default_skill_2',
      label: 'Dart',
      group: 'paramecia',
      style: 'gold',
      order: 1,
    ),
    SkillItem(
      id: 'default_skill_3',
      label: 'Kotlin',
      group: 'paramecia',
      style: 'parchment',
      order: 2,
    ),
    SkillItem(
      id: 'default_skill_4',
      label: 'Java',
      group: 'paramecia',
      style: 'parchment',
      order: 3,
    ),
    SkillItem(
      id: 'default_skill_5',
      label: 'Android',
      group: 'paramecia',
      style: 'parchment',
      order: 4,
    ),
    SkillItem(
      id: 'default_skill_6',
      label: 'Firebase',
      group: 'logia',
      style: 'crimson',
      order: 5,
    ),
    SkillItem(
      id: 'default_skill_7',
      label: 'REST APIs',
      group: 'logia',
      style: 'crimson',
      order: 6,
    ),
    SkillItem(
      id: 'default_skill_8',
      label: 'MySQL',
      group: 'logia',
      style: 'navy',
      order: 7,
    ),
    SkillItem(
      id: 'default_skill_9',
      label: 'MongoDB',
      group: 'logia',
      style: 'navy',
      order: 8,
    ),
    SkillItem(
      id: 'default_skill_10',
      label: 'Git & GitHub',
      group: 'logia',
      style: 'navy',
      order: 9,
    ),
  ];

  static const List<HakiTierItem> defaultHakiTiers = [
    HakiTierItem(
      id: 'default_haki_1',
      badge: "CONQUEROR'S",
      tierStyle: 'purple',
      title: 'Problem-Solving & Clean Architecture',
      description:
          'Designing modular cross-platform Flutter flows, state management, and scalable app structures.',
      order: 0,
    ),
    HakiTierItem(
      id: 'default_haki_2',
      badge: 'ARMAMENT',
      tierStyle: 'crimson',
      title: 'Unit Testing & Agile Methodology',
      description:
          'Ensuring production stability through unit tests, structured code reviews, and sprint teamwork.',
      order: 1,
    ),
    HakiTierItem(
      id: 'default_haki_3',
      badge: 'OBSERVATION',
      tierStyle: 'gold',
      title: 'Performance & Adaptability',
      description:
          'Optimizing UI responsiveness, hunting edge-case bugs, and adapting across mobile stacks.',
      order: 2,
    ),
  ];

  // ---------------------------------------------------------------------------
  // Public Website Streams (with fallback to defaults)
  // ---------------------------------------------------------------------------

  Stream<SiteProfile> watchProfile() {
    if (!isFirebaseReady) {
      return Stream.value(SiteProfile.defaults);
    }
    return _db
        .collection(siteConfigCollection)
        .doc(profileDocId)
        .snapshots()
        .map((doc) {
          final data = doc.data();
          if (!doc.exists || data == null) return SiteProfile.defaults;
          return SiteProfile.fromMap(data);
        })
        .handleError((_) => SiteProfile.defaults);
  }

  Stream<List<EducationItem>> watchEducation() {
    if (!isFirebaseReady) {
      return Stream.value(defaultEducation);
    }
    return _db
        .collection(educationCollection)
        .orderBy('order')
        .snapshots()
        .map((snapshot) {
          if (snapshot.docs.isEmpty) return defaultEducation;
          return snapshot.docs
              .map((doc) => EducationItem.fromMap(doc.id, doc.data()))
              .toList();
        })
        .handleError((_) => defaultEducation);
  }

  Stream<List<SkillItem>> watchSkills() {
    if (!isFirebaseReady) {
      return Stream.value(defaultSkills);
    }
    return _db
        .collection(skillsCollection)
        .orderBy('order')
        .snapshots()
        .map((snapshot) {
          if (snapshot.docs.isEmpty) return defaultSkills;
          return snapshot.docs
              .map((doc) => SkillItem.fromMap(doc.id, doc.data()))
              .toList();
        })
        .handleError((_) => defaultSkills);
  }

  Stream<List<HakiTierItem>> watchHakiTiers() {
    if (!isFirebaseReady) {
      return Stream.value(defaultHakiTiers);
    }
    return _db
        .collection(hakiTiersCollection)
        .orderBy('order')
        .snapshots()
        .map((snapshot) {
          if (snapshot.docs.isEmpty) return defaultHakiTiers;
          return snapshot.docs
              .map((doc) => HakiTierItem.fromMap(doc.id, doc.data()))
              .toList();
        })
        .handleError((_) => defaultHakiTiers);
  }

  Stream<List<ExperienceItem>> watchExperiences() {
    if (!isFirebaseReady) {
      return Stream.value(defaultExperiences);
    }
    return _db
        .collection(experiencesCollection)
        .orderBy('order')
        .snapshots()
        .map((snapshot) {
          if (snapshot.docs.isEmpty) {
            return defaultExperiences;
          }
          return snapshot.docs
              .map((doc) => ExperienceItem.fromMap(doc.id, doc.data()))
              .toList();
        })
        .handleError((_) => defaultExperiences);
  }

  Stream<List<ProjectItem>> watchProjects() {
    if (!isFirebaseReady) {
      return Stream.value(defaultProjects);
    }
    return _db
        .collection(projectsCollection)
        .orderBy('order')
        .snapshots()
        .map((snapshot) {
          if (snapshot.docs.isEmpty) {
            return defaultProjects;
          }
          return snapshot.docs
              .map((doc) => ProjectItem.fromMap(doc.id, doc.data()))
              .toList();
        })
        .handleError((_) => defaultProjects);
  }

  // ---------------------------------------------------------------------------
  // Admin Streams (raw Firestore state, empty if not yet seeded)
  // ---------------------------------------------------------------------------

  Stream<List<ExperienceItem>> watchExperiencesAdmin() {
    if (!isFirebaseReady) {
      return Stream.value(const []);
    }
    return _db
        .collection(experiencesCollection)
        .orderBy('order')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => ExperienceItem.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  Stream<List<ProjectItem>> watchProjectsAdmin() {
    if (!isFirebaseReady) {
      return Stream.value(const []);
    }
    return _db
        .collection(projectsCollection)
        .orderBy('order')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => ProjectItem.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  // ---------------------------------------------------------------------------
  // Experience CRUD
  // ---------------------------------------------------------------------------

  Future<void> addExperience(ExperienceItem item) async {
    _ensureReady();
    await _db.collection(experiencesCollection).add(item.toMap());
  }

  Future<void> updateExperience(ExperienceItem item) async {
    _ensureReady();
    await _db
        .collection(experiencesCollection)
        .doc(item.id)
        .update(item.toMap());
  }

  Future<void> deleteExperience(String id) async {
    _ensureReady();
    await _db.collection(experiencesCollection).doc(id).delete();
  }

  Future<void> seedDefaultExperiences() async {
    _ensureReady();
    final batch = _db.batch();
    final col = _db.collection(experiencesCollection);
    for (final exp in defaultExperiences) {
      batch.set(col.doc(), exp.toMap());
    }
    await batch.commit();
  }

  // ---------------------------------------------------------------------------
  // Project CRUD
  // ---------------------------------------------------------------------------

  Future<void> addProject(ProjectItem item) async {
    _ensureReady();
    await _db.collection(projectsCollection).add(item.toMap());
  }

  Future<void> updateProject(ProjectItem item) async {
    _ensureReady();
    await _db.collection(projectsCollection).doc(item.id).update(item.toMap());
  }

  Future<void> deleteProject(String id) async {
    _ensureReady();
    await _db.collection(projectsCollection).doc(id).delete();
  }

  Future<void> seedDefaultProjects() async {
    _ensureReady();
    final batch = _db.batch();
    final col = _db.collection(projectsCollection);
    for (final proj in defaultProjects) {
      batch.set(col.doc(), proj.toMap());
    }
    await batch.commit();
  }

  Stream<SiteProfile?> watchProfileAdmin() {
    if (!isFirebaseReady) {
      return Stream.value(null);
    }
    return _db
        .collection(siteConfigCollection)
        .doc(profileDocId)
        .snapshots()
        .map((doc) {
          final data = doc.data();
          if (!doc.exists || data == null) return null;
          return SiteProfile.fromMap(data);
        });
  }

  Stream<List<EducationItem>> watchEducationAdmin() {
    if (!isFirebaseReady) {
      return Stream.value(const []);
    }
    return _db
        .collection(educationCollection)
        .orderBy('order')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => EducationItem.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  Stream<List<SkillItem>> watchSkillsAdmin() {
    if (!isFirebaseReady) {
      return Stream.value(const []);
    }
    return _db
        .collection(skillsCollection)
        .orderBy('order')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => SkillItem.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  Stream<List<HakiTierItem>> watchHakiTiersAdmin() {
    if (!isFirebaseReady) {
      return Stream.value(const []);
    }
    return _db
        .collection(hakiTiersCollection)
        .orderBy('order')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => HakiTierItem.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  Future<void> saveProfile(SiteProfile profile) async {
    _ensureReady();
    await _db
        .collection(siteConfigCollection)
        .doc(profileDocId)
        .set(profile.toMap());
  }

  // ---------------------------------------------------------------------------
  // Education CRUD
  // ---------------------------------------------------------------------------

  Future<void> addEducation(EducationItem item) async {
    _ensureReady();
    await _db.collection(educationCollection).add(item.toMap());
  }

  Future<void> updateEducation(EducationItem item) async {
    _ensureReady();
    await _db
        .collection(educationCollection)
        .doc(item.id)
        .update(item.toMap());
  }

  Future<void> deleteEducation(String id) async {
    _ensureReady();
    await _db.collection(educationCollection).doc(id).delete();
  }

  Future<void> seedDefaultEducation() async {
    _ensureReady();
    final batch = _db.batch();
    final col = _db.collection(educationCollection);
    for (final edu in defaultEducation) {
      batch.set(col.doc(), edu.toMap());
    }
    await batch.commit();
  }

  // ---------------------------------------------------------------------------
  // Skills & Haki Tiers CRUD
  // ---------------------------------------------------------------------------

  Future<void> addSkill(SkillItem item) async {
    _ensureReady();
    await _db.collection(skillsCollection).add(item.toMap());
  }

  Future<void> updateSkill(SkillItem item) async {
    _ensureReady();
    await _db.collection(skillsCollection).doc(item.id).update(item.toMap());
  }

  Future<void> deleteSkill(String id) async {
    _ensureReady();
    await _db.collection(skillsCollection).doc(id).delete();
  }

  Future<void> seedDefaultSkills() async {
    _ensureReady();
    final batch = _db.batch();
    final col = _db.collection(skillsCollection);
    for (final skill in defaultSkills) {
      batch.set(col.doc(), skill.toMap());
    }
    await batch.commit();
  }

  Future<void> addHakiTier(HakiTierItem item) async {
    _ensureReady();
    await _db.collection(hakiTiersCollection).add(item.toMap());
  }

  Future<void> updateHakiTier(HakiTierItem item) async {
    _ensureReady();
    await _db
        .collection(hakiTiersCollection)
        .doc(item.id)
        .update(item.toMap());
  }

  Future<void> deleteHakiTier(String id) async {
    _ensureReady();
    await _db.collection(hakiTiersCollection).doc(id).delete();
  }

  Future<void> seedDefaultHakiTiers() async {
    _ensureReady();
    final batch = _db.batch();
    final col = _db.collection(hakiTiersCollection);
    for (final tier in defaultHakiTiers) {
      batch.set(col.doc(), tier.toMap());
    }
    await batch.commit();
  }

  void _ensureReady() {
    if (!isFirebaseReady) {
      throw StateError(
        'Firebase is not configured yet. Run `flutterfire configure` first.',
      );
    }
  }
}
