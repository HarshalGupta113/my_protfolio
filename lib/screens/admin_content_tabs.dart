import 'package:flutter/material.dart';
import '../models/education_item.dart';
import '../models/site_profile.dart';
import '../models/skill_item.dart';
import '../services/portfolio_repository.dart';
import '../widgets/grand_line_components.dart';
import '../widgets/visual_effects.dart';

// =============================================================================
// SHARED ADMIN HELPERS
// =============================================================================

InputDecoration _inputDecoration({
  required String label,
  required String hint,
  IconData? icon,
}) {
  return InputDecoration(
    labelText: label,
    hintText: hint,
    labelStyle: AppTypography.mono(
      color: AppColors.onParchment,
      fontSize: 12,
      fontWeight: FontWeight.w600,
    ),
    hintStyle: AppTypography.sans(
      color: AppColors.parchmentMuted.withValues(alpha: 0.7),
      fontSize: 13,
    ),
    prefixIcon:
        icon != null ? Icon(icon, color: AppColors.ropeWood, size: 18) : null,
    filled: true,
    fillColor: AppColors.parchmentLowest,
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(4),
      borderSide: const BorderSide(color: AppColors.ropeWood, width: 1.5),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(4),
      borderSide: const BorderSide(
        color: AppColors.strawHatCrimson,
        width: 2,
      ),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(4),
      borderSide: const BorderSide(
        color: AppColors.strawHatCrimson,
        width: 1.5,
      ),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(4),
      borderSide: const BorderSide(
        color: AppColors.strawHatCrimson,
        width: 2,
      ),
    ),
  );
}

class _AdminBadge extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;

  const _AdminBadge({required this.label, required this.bg, required this.fg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: AppTypography.mono(
          color: fg,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _AdminEmptyState extends StatelessWidget {
  final String title;
  final String subtitle;

  const _AdminEmptyState({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return ParchmentCard(
      borderWidth: 2,
      padding: const EdgeInsets.all(28),
      child: Column(
        children: [
          const Icon(
            Icons.inbox_outlined,
            size: 40,
            color: AppColors.ropeWood,
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: AppTypography.heading(
              color: AppColors.onParchment,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: AppTypography.sans(
              color: AppColors.parchmentInk,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

class _AdminErrorState extends StatelessWidget {
  final String message;
  const _AdminErrorState({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          'Firestore Error:\n$message',
          textAlign: TextAlign.center,
          style: AppTypography.sans(color: AppColors.parchment),
        ),
      ),
    );
  }
}

Future<bool> _confirmDeleteDialog(
  BuildContext context, {
  required String title,
  required String label,
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: AppColors.parchment,
      title: Text(
        title,
        style: AppTypography.heading(color: AppColors.onParchment),
      ),
      content: Text(
        'Remove "$label" from Firestore?',
        style: AppTypography.sans(color: AppColors.parchmentInk),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.strawHatCrimson,
            foregroundColor: Colors.white,
          ),
          onPressed: () => Navigator.pop(ctx, true),
          child: const Text('Delete'),
        ),
      ],
    ),
  );
  return confirmed == true;
}

// =============================================================================
// 1. PROFILE, ABOUT & CONTACT TAB
// =============================================================================

class ProfileAdminTab extends StatelessWidget {
  const ProfileAdminTab({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<SiteProfile?>(
      stream: PortfolioRepository.instance.watchProfileAdmin(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _AdminErrorState(message: '${snapshot.error}');
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.pirateGold),
          );
        }
        return _ProfileForm(
          initial: snapshot.data ?? SiteProfile.defaults,
          isSeeded: snapshot.data != null,
        );
      },
    );
  }
}

class _ProfileForm extends StatefulWidget {
  final SiteProfile initial;
  final bool isSeeded;

  const _ProfileForm({required this.initial, required this.isSeeded});

  @override
  State<_ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<_ProfileForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _posterName;
  late final TextEditingController _bounty;
  late final TextEditingController _division;
  late final TextEditingController _statusBadge;
  late final TextEditingController _headline;
  late final TextEditingController _subheadline;
  late final TextEditingController _stat1Val;
  late final TextEditingController _stat1Lbl;
  late final TextEditingController _stat2Val;
  late final TextEditingController _stat2Lbl;
  late final TextEditingController _stat3Val;
  late final TextEditingController _stat3Lbl;

  late final TextEditingController _aboutRoles;
  late final TextEditingController _aboutTitle;
  late final TextEditingController _aboutBioPrimary;
  late final TextEditingController _aboutBioSecondary;
  late final TextEditingController _homePort;
  late final TextEditingController _captainStats;

  late final TextEditingController _email;
  late final TextEditingController _githubUrl;
  late final TextEditingController _linkedinUrl;
  late final TextEditingController _resumeUrl;
  late final TextEditingController _contactHeadline;
  late final TextEditingController _contactSubtext;

  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final p = widget.initial;
    _posterName = TextEditingController(text: p.posterName);
    _bounty = TextEditingController(text: p.bounty);
    _division = TextEditingController(text: p.division);
    _statusBadge = TextEditingController(text: p.statusBadge);
    _headline = TextEditingController(text: p.headline);
    _subheadline = TextEditingController(text: p.subheadline);
    _stat1Val = TextEditingController(text: p.stat1Value);
    _stat1Lbl = TextEditingController(text: p.stat1Label);
    _stat2Val = TextEditingController(text: p.stat2Value);
    _stat2Lbl = TextEditingController(text: p.stat2Label);
    _stat3Val = TextEditingController(text: p.stat3Value);
    _stat3Lbl = TextEditingController(text: p.stat3Label);

    _aboutRoles = TextEditingController(text: p.aboutRoles.join('\n'));
    _aboutTitle = TextEditingController(text: p.aboutTitle);
    _aboutBioPrimary = TextEditingController(text: p.aboutBioPrimary);
    _aboutBioSecondary = TextEditingController(text: p.aboutBioSecondary);
    _homePort = TextEditingController(text: p.homePort);
    _captainStats = TextEditingController(
      text: p.captainStats.map((s) => '${s.label} | ${s.percent}').join('\n'),
    );

    _email = TextEditingController(text: p.email);
    _githubUrl = TextEditingController(text: p.githubUrl);
    _linkedinUrl = TextEditingController(text: p.linkedinUrl);
    _resumeUrl = TextEditingController(text: p.resumeUrl);
    _contactHeadline = TextEditingController(text: p.contactHeadline);
    _contactSubtext = TextEditingController(text: p.contactSubtext);
  }

  @override
  void dispose() {
    for (final c in [
      _posterName,
      _bounty,
      _division,
      _statusBadge,
      _headline,
      _subheadline,
      _stat1Val,
      _stat1Lbl,
      _stat2Val,
      _stat2Lbl,
      _stat3Val,
      _stat3Lbl,
      _aboutRoles,
      _aboutTitle,
      _aboutBioPrimary,
      _aboutBioSecondary,
      _homePort,
      _captainStats,
      _email,
      _githubUrl,
      _linkedinUrl,
      _resumeUrl,
      _contactHeadline,
      _contactSubtext,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  List<CaptainStat> _parseCaptainStats() {
    final lines = _captainStats.text
        .split('\n')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty);
    final result = <CaptainStat>[];
    for (final line in lines) {
      final parts = line.split('|');
      final label = parts.first.trim();
      final pct = parts.length > 1 ? int.tryParse(parts[1].trim()) ?? 85 : 85;
      if (label.isNotEmpty) {
        result.add(CaptainStat(label: label, percent: pct.clamp(0, 100)));
      }
    }
    return result.isEmpty ? SiteProfile.defaults.captainStats : result;
  }

  Future<void> _save() async {
    if (_saving || !_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final roles = _aboutRoles.text
        .split('\n')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    final profile = SiteProfile(
      posterName: _posterName.text.trim(),
      bounty: _bounty.text.trim(),
      division: _division.text.trim(),
      statusBadge: _statusBadge.text.trim(),
      headline: _headline.text.trim(),
      subheadline: _subheadline.text.trim(),
      stat1Value: _stat1Val.text.trim(),
      stat1Label: _stat1Lbl.text.trim(),
      stat2Value: _stat2Val.text.trim(),
      stat2Label: _stat2Lbl.text.trim(),
      stat3Value: _stat3Val.text.trim(),
      stat3Label: _stat3Lbl.text.trim(),
      aboutRoles: roles.isEmpty ? SiteProfile.defaults.aboutRoles : roles,
      aboutTitle: _aboutTitle.text.trim(),
      aboutBioPrimary: _aboutBioPrimary.text.trim(),
      aboutBioSecondary: _aboutBioSecondary.text.trim(),
      homePort: _homePort.text.trim(),
      captainStats: _parseCaptainStats(),
      email: _email.text.trim(),
      githubUrl: _githubUrl.text.trim(),
      linkedinUrl: _linkedinUrl.text.trim(),
      resumeUrl: _resumeUrl.text.trim(),
      contactHeadline: _contactHeadline.text.trim(),
      contactSubtext: _contactSubtext.text.trim(),
    );

    try {
      await PortfolioRepository.instance.saveProfile(profile);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Profile & Contact saved to Firestore!'),
            backgroundColor: AppColors.oceanNavy,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error saving profile: $e'),
            backgroundColor: AppColors.strawHatCrimson,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Widget _field(
    TextEditingController controller,
    String label,
    String hint, {
    int maxLines = 1,
    bool requiredField = true,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      style: AppTypography.sans(color: AppColors.onParchment, fontSize: 14),
      decoration: _inputDecoration(label: label, hint: hint),
      validator: requiredField
          ? (v) => (v == null || v.trim().isEmpty) ? '$label is required' : null
          : null,
    );
  }

  Widget _sectionCard(String title, IconData icon, List<Widget> children) {
    return ParchmentCard(
      borderWidth: 2,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.strawHatCrimson, size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: AppTypography.heading(
                  color: AppColors.onParchment,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 960),
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Profile, About & Contact',
                        style: AppTypography.heading(
                          color: AppColors.parchment,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (!widget.isSeeded)
                        Text(
                          'Showing local defaults — click Save Profile to publish to Firestore.',
                          style: AppTypography.sans(
                            color: AppColors.treasureGold,
                            fontSize: 12,
                          ),
                        ),
                    ],
                  ),
                  ElevatedButton.icon(
                    onPressed: _saving ? null : _save,
                    icon: _saving
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.save_outlined),
                    label: Text(_saving ? 'Saving...' : 'Save Profile'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.strawHatCrimson,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 12,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _sectionCard('Hero & Wanted Poster', Icons.sailing_outlined, [
                Row(
                  children: [
                    Expanded(
                      child: _field(_posterName, 'Poster Name', 'HARSHAL GUPTA'),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _field(_bounty, 'Bounty', '฿ 1,500,000,000-'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _field(
                        _division,
                        'Division Label',
                        'MARINE HQ · SOFTWARE & FLUTTER DIVISION',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _field(
                        _statusBadge,
                        'Status Badge',
                        'SET SAIL FOR PRODUCTION',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _field(
                  _headline,
                  'Hero Headline',
                  'Flutter & Full-Stack Navigator',
                ),
                const SizedBox(height: 12),
                _field(
                  _subheadline,
                  'Hero Subheadline',
                  'Short intro...',
                  maxLines: 3,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: _field(_stat1Val, 'Stat 1 Value', '2+ Yrs')),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _field(_stat1Lbl, 'Stat 1 Label', 'VOYAGE TIME'),
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: _field(_stat2Val, 'Stat 2 Value', '4+')),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _field(_stat2Lbl, 'Stat 2 Label', 'APPS SHIPPED'),
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: _field(_stat3Val, 'Stat 3 Value', '99.8%')),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _field(_stat3Lbl, 'Stat 3 Label', 'CRASH-FREE'),
                    ),
                  ],
                ),
              ]),
              const SizedBox(height: 20),
              _sectionCard("About & Captain's Stats", Icons.explore_outlined, [
                _field(_aboutTitle, 'About Headline', 'Charting clean...'),
                const SizedBox(height: 12),
                _field(
                  _aboutBioPrimary,
                  'Primary Bio',
                  'Main bio paragraph...',
                  maxLines: 3,
                ),
                const SizedBox(height: 12),
                _field(
                  _aboutBioSecondary,
                  'Secondary Bio',
                  'Second bio paragraph...',
                  maxLines: 2,
                  requiredField: false,
                ),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _field(
                        _aboutRoles,
                        'Rotating Roles (one per line)',
                        'Flutter & Dart Specialist',
                        maxLines: 4,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _field(
                        _captainStats,
                        "Captain's Stats (Label | Percent)",
                        'Flutter & Dart Mastery | 92',
                        maxLines: 4,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _field(_homePort, 'Home Port', 'Mumbai · Remote Ready'),
              ]),
              const SizedBox(height: 20),
              _sectionCard('Contact & Social Links', Icons.call_outlined, [
                Row(
                  children: [
                    Expanded(
                      child: _field(_email, 'Email', 'you@example.com'),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _field(
                        _resumeUrl,
                        'Resume PDF URL (optional)',
                        'https://...',
                        requiredField: false,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _field(
                        _githubUrl,
                        'GitHub URL',
                        'https://github.com/...',
                        requiredField: false,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _field(
                        _linkedinUrl,
                        'LinkedIn URL',
                        'https://linkedin.com/in/...',
                        requiredField: false,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _field(
                  _contactHeadline,
                  'Contact Panel Title',
                  'Hail the Ship Directly',
                ),
                const SizedBox(height: 12),
                _field(
                  _contactSubtext,
                  'Contact Panel Description',
                  'Recruiting a Flutter & Software Navigator...',
                  maxLines: 2,
                ),
              ]),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// 2. EDUCATION CRUD TAB
// =============================================================================

class EducationAdminTab extends StatelessWidget {
  const EducationAdminTab({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = PortfolioRepository.instance;

    return StreamBuilder<List<EducationItem>>(
      stream: repo.watchEducationAdmin(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _AdminErrorState(message: '${snapshot.error}');
        }
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.pirateGold),
          );
        }

        final items = snapshot.data!;

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      'Education (${items.length})',
                      style: AppTypography.heading(
                        color: AppColors.parchment,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        if (items.isEmpty)
                          OutlinedButton.icon(
                            onPressed: () async {
                              await repo.seedDefaultEducation();
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Default education seeded!'),
                                  ),
                                );
                              }
                            },
                            icon: const Icon(Icons.cloud_upload_outlined),
                            label: const Text('Seed Default Education'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.treasureGold,
                              side: const BorderSide(
                                color: AppColors.pirateGold,
                              ),
                            ),
                          ),
                        ElevatedButton.icon(
                          onPressed: () => _openEducationDialog(
                            context,
                            nextOrder: items.length,
                          ),
                          icon: const Icon(Icons.add),
                          label: const Text('Add Education'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.strawHatCrimson,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                if (items.isEmpty)
                  const _AdminEmptyState(
                    title: 'No Education in Firestore Yet',
                    subtitle:
                        'Click "Seed Default Education" to import your existing degrees, or "Add Education" to create one.',
                  )
                else
                  ...items.map(
                    (edu) => Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: ParchmentCard(
                        borderWidth: 2,
                        padding: const EdgeInsets.all(18),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: AppColors.oceanNavy,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.pirateGold,
                                  width: 2,
                                ),
                              ),
                              child: Icon(
                                edu.icon,
                                color: AppColors.treasureGold,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 6,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    children: [
                                      Text(
                                        edu.degree,
                                        style: AppTypography.heading(
                                          color: AppColors.onParchment,
                                          fontSize: 17,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      _AdminBadge(
                                        label: edu.badgeLabel.toUpperCase(),
                                        bg: edu.highlight
                                            ? AppColors.strawHatCrimson
                                            : AppColors.oceanNavy,
                                        fg: edu.highlight
                                            ? Colors.white
                                            : AppColors.treasureGold,
                                      ),
                                      _AdminBadge(
                                        label: 'ORDER ${edu.order}',
                                        bg: AppColors.oceanNavy,
                                        fg: AppColors.parchment,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${edu.year} · ${edu.gradeLabel}',
                                    style: AppTypography.mono(
                                      color: AppColors.strawHatCrimson,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    edu.institute,
                                    style: AppTypography.sans(
                                      color: AppColors.parchmentInk,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip: 'Edit',
                              onPressed: () => _openEducationDialog(
                                context,
                                existing: edu,
                              ),
                              icon: const Icon(
                                Icons.edit_outlined,
                                color: AppColors.oceanNavy,
                              ),
                            ),
                            IconButton(
                              tooltip: 'Delete',
                              onPressed: () async {
                                final ok = await _confirmDeleteDialog(
                                  context,
                                  title: 'Delete Education',
                                  label: edu.degree,
                                );
                                if (ok) {
                                  await repo.deleteEducation(edu.id);
                                }
                              },
                              icon: const Icon(
                                Icons.delete_outline,
                                color: AppColors.strawHatCrimson,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _openEducationDialog(
    BuildContext context, {
    EducationItem? existing,
    int nextOrder = 0,
  }) {
    return showDialog(
      context: context,
      builder: (_) =>
          _EducationFormDialog(existing: existing, defaultOrder: nextOrder),
    );
  }
}

class _EducationFormDialog extends StatefulWidget {
  final EducationItem? existing;
  final int defaultOrder;

  const _EducationFormDialog({this.existing, required this.defaultOrder});

  @override
  State<_EducationFormDialog> createState() => _EducationFormDialogState();
}

class _EducationFormDialogState extends State<_EducationFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _degree;
  late final TextEditingController _badgeLabel;
  late final TextEditingController _year;
  late final TextEditingController _institute;
  late final TextEditingController _gradeLabel;
  late final TextEditingController _order;
  late String _iconKey;
  late bool _highlight;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _degree = TextEditingController(text: e?.degree ?? '');
    _badgeLabel = TextEditingController(
      text: e?.badgeLabel ?? 'Academic Scroll',
    );
    _year = TextEditingController(text: e?.year ?? '');
    _institute = TextEditingController(text: e?.institute ?? '');
    _gradeLabel = TextEditingController(text: e?.gradeLabel ?? '');
    _order = TextEditingController(
      text: (e?.order ?? widget.defaultOrder).toString(),
    );
    _iconKey = e?.iconKey ?? 'school';
    _highlight = e?.highlight ?? false;
  }

  @override
  void dispose() {
    _degree.dispose();
    _badgeLabel.dispose();
    _year.dispose();
    _institute.dispose();
    _gradeLabel.dispose();
    _order.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving || !_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final item = EducationItem(
      id: widget.existing?.id ?? '',
      badgeLabel: _badgeLabel.text.trim(),
      highlight: _highlight,
      year: _year.text.trim(),
      degree: _degree.text.trim(),
      institute: _institute.text.trim(),
      gradeLabel: _gradeLabel.text.trim(),
      iconKey: _iconKey,
      order: int.tryParse(_order.text.trim()) ?? 0,
    );

    try {
      final repo = PortfolioRepository.instance;
      if (widget.existing == null) {
        await repo.addEducation(item);
      } else {
        await repo.updateEducation(item);
      }
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.parchment,
      title: Text(
        widget.existing == null ? 'Add Education' : 'Edit Education',
        style: AppTypography.heading(color: AppColors.onParchment),
      ),
      content: SizedBox(
        width: 520,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _degree,
                  decoration: _inputDecoration(
                    label: 'Degree',
                    hint: 'Master of Computer Application (MCA)',
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _badgeLabel,
                        decoration: _inputDecoration(
                          label: 'Badge Label',
                          hint: 'Academic Scroll',
                        ),
                        validator: (v) =>
                            (v == null || v.trim().isEmpty) ? 'Required' : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 100,
                      child: TextFormField(
                        controller: _year,
                        decoration: _inputDecoration(
                          label: 'Year',
                          hint: '2025',
                        ),
                        validator: (v) =>
                            (v == null || v.trim().isEmpty) ? 'Required' : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 80,
                      child: TextFormField(
                        controller: _order,
                        keyboardType: TextInputType.number,
                        decoration: _inputDecoration(label: 'Order', hint: '0'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _institute,
                  maxLines: 3,
                  decoration: _inputDecoration(
                    label: 'Institute & Summary',
                    hint: 'College name & coursework...',
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _gradeLabel,
                  decoration: _inputDecoration(
                    label: 'Grade / CGPI',
                    hint: '7.98 CGPI · First Class',
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _iconKey,
                        decoration: _inputDecoration(label: 'Icon', hint: ''),
                        items: EducationItem.iconOptions.keys
                            .map(
                              (k) => DropdownMenuItem(value: k, child: Text(k)),
                            )
                            .toList(),
                        onChanged: (v) =>
                            setState(() => _iconKey = v ?? 'school'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Crimson Badge'),
                        value: _highlight,
                        onChanged: (v) => setState(() => _highlight = v),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _saving ? null : _save,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.strawHatCrimson,
            foregroundColor: Colors.white,
          ),
          child: Text(_saving ? 'Saving...' : 'Save'),
        ),
      ],
    );
  }
}

// =============================================================================
// 3. SKILLS & HAKI TIERS TAB
// =============================================================================

class SkillsAdminTab extends StatelessWidget {
  const SkillsAdminTab({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = PortfolioRepository.instance;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 960),
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            _SkillsListSection(repo: repo),
            const SizedBox(height: 32),
            _HakiTiersListSection(repo: repo),
          ],
        ),
      ),
    );
  }
}

class _SkillsListSection extends StatelessWidget {
  final PortfolioRepository repo;
  const _SkillsListSection({required this.repo});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<SkillItem>>(
      stream: repo.watchSkillsAdmin(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _AdminErrorState(message: '${snapshot.error}');
        }
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.pirateGold),
          );
        }

        final items = snapshot.data!;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  'Devil Fruit Stack · Skills (${items.length})',
                  style: AppTypography.heading(
                    color: AppColors.parchment,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    if (items.isEmpty)
                      OutlinedButton.icon(
                        onPressed: () async {
                          await repo.seedDefaultSkills();
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Default skills seeded!'),
                              ),
                            );
                          }
                        },
                        icon: const Icon(Icons.cloud_upload_outlined),
                        label: const Text('Seed Default Skills'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.treasureGold,
                          side: const BorderSide(color: AppColors.pirateGold),
                        ),
                      ),
                    ElevatedButton.icon(
                      onPressed: () => showDialog(
                        context: context,
                        builder: (_) =>
                            _SkillFormDialog(defaultOrder: items.length),
                      ),
                      icon: const Icon(Icons.add),
                      label: const Text('Add Skill'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.strawHatCrimson,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (items.isEmpty)
              const _AdminEmptyState(
                title: 'No Skills in Firestore Yet',
                subtitle:
                    'Click "Seed Default Skills" to import your existing tech stack, or "Add Skill" to create one.',
              )
            else
              ...items.map(
                (s) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: ParchmentCard(
                    borderWidth: 2,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(
                                s.label,
                                style: AppTypography.heading(
                                  color: AppColors.onParchment,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              _AdminBadge(
                                label: s.group.toUpperCase(),
                                bg: AppColors.oceanNavy,
                                fg: AppColors.treasureGold,
                              ),
                              _AdminBadge(
                                label: s.style.toUpperCase(),
                                bg: AppColors.strawHatCrimson,
                                fg: Colors.white,
                              ),
                              _AdminBadge(
                                label: 'ORDER ${s.order}',
                                bg: AppColors.ropeWood,
                                fg: Colors.white,
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: 'Edit',
                          onPressed: () => showDialog(
                            context: context,
                            builder: (_) => _SkillFormDialog(
                              existing: s,
                              defaultOrder: s.order,
                            ),
                          ),
                          icon: const Icon(
                            Icons.edit_outlined,
                            color: AppColors.oceanNavy,
                          ),
                        ),
                        IconButton(
                          tooltip: 'Delete',
                          onPressed: () async {
                            final ok = await _confirmDeleteDialog(
                              context,
                              title: 'Delete Skill',
                              label: s.label,
                            );
                            if (ok) await repo.deleteSkill(s.id);
                          },
                          icon: const Icon(
                            Icons.delete_outline,
                            color: AppColors.strawHatCrimson,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _HakiTiersListSection extends StatelessWidget {
  final PortfolioRepository repo;
  const _HakiTiersListSection({required this.repo});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<HakiTierItem>>(
      stream: repo.watchHakiTiersAdmin(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _AdminErrorState(message: '${snapshot.error}');
        }
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.pirateGold),
          );
        }

        final items = snapshot.data!;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  'Haki Mastery Tiers (${items.length})',
                  style: AppTypography.heading(
                    color: AppColors.parchment,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    if (items.isEmpty)
                      OutlinedButton.icon(
                        onPressed: () async {
                          await repo.seedDefaultHakiTiers();
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Default Haki tiers seeded!'),
                              ),
                            );
                          }
                        },
                        icon: const Icon(Icons.cloud_upload_outlined),
                        label: const Text('Seed Default Tiers'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.treasureGold,
                          side: const BorderSide(color: AppColors.pirateGold),
                        ),
                      ),
                    ElevatedButton.icon(
                      onPressed: () => showDialog(
                        context: context,
                        builder: (_) =>
                            _HakiTierFormDialog(defaultOrder: items.length),
                      ),
                      icon: const Icon(Icons.add),
                      label: const Text('Add Haki Tier'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.strawHatCrimson,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (items.isEmpty)
              const _AdminEmptyState(
                title: 'No Haki Tiers in Firestore Yet',
                subtitle:
                    'Click "Seed Default Tiers" to import your existing discipline cards, or "Add Haki Tier" to create one.',
              )
            else
              ...items.map(
                (t) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: ParchmentCard(
                    borderWidth: 2,
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Wrap(
                                spacing: 8,
                                runSpacing: 6,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  _AdminBadge(
                                    label: t.badge,
                                    bg: AppColors.oceanNavy,
                                    fg: AppColors.treasureGold,
                                  ),
                                  Text(
                                    t.title,
                                    style: AppTypography.heading(
                                      color: AppColors.onParchment,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  _AdminBadge(
                                    label: 'ORDER ${t.order}',
                                    bg: AppColors.ropeWood,
                                    fg: Colors.white,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                t.description,
                                style: AppTypography.sans(
                                  color: AppColors.parchmentInk,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: 'Edit',
                          onPressed: () => showDialog(
                            context: context,
                            builder: (_) => _HakiTierFormDialog(
                              existing: t,
                              defaultOrder: t.order,
                            ),
                          ),
                          icon: const Icon(
                            Icons.edit_outlined,
                            color: AppColors.oceanNavy,
                          ),
                        ),
                        IconButton(
                          tooltip: 'Delete',
                          onPressed: () async {
                            final ok = await _confirmDeleteDialog(
                              context,
                              title: 'Delete Haki Tier',
                              label: t.title,
                            );
                            if (ok) await repo.deleteHakiTier(t.id);
                          },
                          icon: const Icon(
                            Icons.delete_outline,
                            color: AppColors.strawHatCrimson,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _SkillFormDialog extends StatefulWidget {
  final SkillItem? existing;
  final int defaultOrder;

  const _SkillFormDialog({this.existing, required this.defaultOrder});

  @override
  State<_SkillFormDialog> createState() => _SkillFormDialogState();
}

class _SkillFormDialogState extends State<_SkillFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _label;
  late final TextEditingController _order;
  late String _group;
  late String _style;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final s = widget.existing;
    _label = TextEditingController(text: s?.label ?? '');
    _order = TextEditingController(
      text: (s?.order ?? widget.defaultOrder).toString(),
    );
    _group = s?.group ?? 'paramecia';
    _style = s?.style ?? 'gold';
  }

  @override
  void dispose() {
    _label.dispose();
    _order.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving || !_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final item = SkillItem(
      id: widget.existing?.id ?? '',
      label: _label.text.trim(),
      group: _group,
      style: _style,
      order: int.tryParse(_order.text.trim()) ?? 0,
    );

    try {
      final repo = PortfolioRepository.instance;
      if (widget.existing == null) {
        await repo.addSkill(item);
      } else {
        await repo.updateSkill(item);
      }
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.parchment,
      title: Text(
        widget.existing == null ? 'Add Skill' : 'Edit Skill',
        style: AppTypography.heading(color: AppColors.onParchment),
      ),
      content: SizedBox(
        width: 420,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _label,
                decoration: _inputDecoration(label: 'Skill Name', hint: 'Dart'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _group,
                decoration: _inputDecoration(label: 'Category Group', hint: ''),
                items: SkillItem.groupOptions
                    .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                    .toList(),
                onChanged: (v) => setState(() => _group = v ?? 'paramecia'),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _style,
                      decoration: _inputDecoration(
                        label: 'Pill Color',
                        hint: '',
                      ),
                      items: SkillItem.styleOptions
                          .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                          .toList(),
                      onChanged: (v) => setState(() => _style = v ?? 'gold'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 90,
                    child: TextFormField(
                      controller: _order,
                      keyboardType: TextInputType.number,
                      decoration: _inputDecoration(label: 'Order', hint: '0'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _saving ? null : _save,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.strawHatCrimson,
            foregroundColor: Colors.white,
          ),
          child: Text(_saving ? 'Saving...' : 'Save'),
        ),
      ],
    );
  }
}

class _HakiTierFormDialog extends StatefulWidget {
  final HakiTierItem? existing;
  final int defaultOrder;

  const _HakiTierFormDialog({this.existing, required this.defaultOrder});

  @override
  State<_HakiTierFormDialog> createState() => _HakiTierFormDialogState();
}

class _HakiTierFormDialogState extends State<_HakiTierFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _badge;
  late final TextEditingController _title;
  late final TextEditingController _description;
  late final TextEditingController _order;
  late String _tierStyle;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final t = widget.existing;
    _badge = TextEditingController(text: t?.badge ?? "CONQUEROR'S");
    _title = TextEditingController(text: t?.title ?? '');
    _description = TextEditingController(text: t?.description ?? '');
    _order = TextEditingController(
      text: (t?.order ?? widget.defaultOrder).toString(),
    );
    _tierStyle = t?.tierStyle ?? 'purple';
  }

  @override
  void dispose() {
    _badge.dispose();
    _title.dispose();
    _description.dispose();
    _order.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving || !_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final item = HakiTierItem(
      id: widget.existing?.id ?? '',
      badge: _badge.text.trim(),
      tierStyle: _tierStyle,
      title: _title.text.trim(),
      description: _description.text.trim(),
      order: int.tryParse(_order.text.trim()) ?? 0,
    );

    try {
      final repo = PortfolioRepository.instance;
      if (widget.existing == null) {
        await repo.addHakiTier(item);
      } else {
        await repo.updateHakiTier(item);
      }
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.parchment,
      title: Text(
        widget.existing == null ? 'Add Haki Tier' : 'Edit Haki Tier',
        style: AppTypography.heading(color: AppColors.onParchment),
      ),
      content: SizedBox(
        width: 460,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _badge,
                      decoration: _inputDecoration(
                        label: 'Badge',
                        hint: 'ARMAMENT',
                      ),
                      validator: (v) =>
                          (v == null || v.trim().isEmpty) ? 'Required' : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _tierStyle,
                      decoration: _inputDecoration(
                        label: 'Badge Color',
                        hint: '',
                      ),
                      items: HakiTierItem.tierStyleOptions
                          .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                          .toList(),
                      onChanged: (v) =>
                          setState(() => _tierStyle = v ?? 'purple'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 80,
                    child: TextFormField(
                      controller: _order,
                      keyboardType: TextInputType.number,
                      decoration: _inputDecoration(label: 'Order', hint: '0'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _title,
                decoration: _inputDecoration(
                  label: 'Title',
                  hint: 'Problem-Solving & Clean Architecture',
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _description,
                maxLines: 3,
                decoration: _inputDecoration(
                  label: 'Description',
                  hint: 'Short description...',
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _saving ? null : _save,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.strawHatCrimson,
            foregroundColor: Colors.white,
          ),
          child: Text(_saving ? 'Saving...' : 'Save'),
        ),
      ],
    );
  }
}
