import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'grand_line_components.dart';
import 'visual_effects.dart';

class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  String _selectedFilter = 'all';

  static const _projects = [
    (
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
    ),
    (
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
    ),
    (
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
    ),
    (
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
    ),
  ];

  Future<void> _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: kIsWeb
            ? LaunchMode.platformDefault
            : LaunchMode.externalApplication,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = AppBreakpoints.isMobile(context);
    final bool isCompact = AppBreakpoints.isCompact(context);
    final filtered = _selectedFilter == 'all'
        ? _projects
        : _projects.where((p) => p.category == _selectedFilter).toList();

    return SectionContainer(
      backgroundColor: AppColors.oceanNavy,
      topDivider: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 24,
            runSpacing: 16,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.end,
            children: [
              StitchSectionHeader(
                icon: Icons.payments_outlined,
                chapterLabel: 'Chapter IV · Featured Work',
                title: 'Bounty Board',
                isMobile: isMobile,
              ),
              _FilterTabs(
                selected: _selectedFilter,
                onSelect: (val) => setState(() => _selectedFilter = val),
              ),
            ],
          ),
          const SizedBox(height: 32),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = isMobile ? 1 : (isCompact ? 2 : 2);
              const spacing = 24.0;
              final cardWidth =
                  (constraints.maxWidth - spacing * (columns - 1)) / columns;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: [
                  for (var i = 0; i < filtered.length; i++)
                    SizedBox(
                      width: cardWidth,
                      child: _BountyCard(
                        index: i,
                        project: filtered[i],
                        onLaunchUrl: _launchURL,
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _FilterTabs extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onSelect;

  const _FilterTabs({required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    const tabs = [
      (id: 'all', label: 'ALL'),
      (id: 'flutter', label: 'FLUTTER'),
      (id: 'android', label: 'ANDROID'),
    ];

    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: AppColors.deepSea,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.ropeWood),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final tab in tabs)
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () => onSelect(tab.id),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: selected == tab.id
                        ? AppColors.pirateGold
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    tab.label,
                    style: AppTypography.mono(
                      color: selected == tab.id
                          ? AppColors.onPirateGold
                          : AppColors.parchment,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _BountyCard extends StatelessWidget {
  final int index;
  final ({
    String category,
    String bounty,
    String title,
    String impact,
    String description,
    List<String> technologies,
    String? androidUrl,
    String? iosUrl,
    String? githubUrl,
  }) project;
  final Future<void> Function(String) onLaunchUrl;

  const _BountyCard({
    required this.index,
    required this.project,
    required this.onLaunchUrl,
  });

  @override
  Widget build(BuildContext context) {
    return ScrollReveal(
      staggerIndex: index,
      style: RevealStyle.fadeUp,
      child: ParchmentCard(
        borderWidth: 4,
        enableHoverLift: true,
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(bottom: 12),
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: AppColors.parchmentInk, width: 2),
                ),
              ),
              child: Column(
                children: [
                  Text(
                    project.bounty,
                    textAlign: TextAlign.center,
                    style: AppTypography.mono(
                      color: AppColors.strawHatCrimson,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.4,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    project.title,
                    textAlign: TextAlign.center,
                    style: AppTypography.heading(
                      color: AppColors.onParchment,
                      fontSize: 19,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.parchmentHigh,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: AppColors.ropeWood),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'IMPACT',
                    style: AppTypography.mono(
                      color: AppColors.parchmentInk,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    project.impact,
                    style: AppTypography.mono(
                      color: AppColors.strawHatCrimson,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Text(
              project.description,
              style: AppTypography.sans(
                color: AppColors.parchmentInk,
                fontSize: 14,
                height: 1.55,
              ),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (var t = 0; t < project.technologies.length; t++)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.oceanNavy,
                      borderRadius: BorderRadius.circular(9999),
                    ),
                    child: Text(
                      project.technologies[t],
                      style: AppTypography.mono(
                        color: t == 0
                            ? AppColors.treasureGold
                            : AppColors.parchment,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.only(top: 12),
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: AppColors.parchmentOutlineVariant),
                ),
              ),
              child: Row(
                children: [
                  if (project.androidUrl != null) ...[
                    Expanded(
                      child: _CardActionButton(
                        icon: FontAwesomeIcons.googlePlay,
                        label: 'Play Store',
                        primary: false,
                        onTap: () => onLaunchUrl(project.androidUrl!),
                      ),
                    ),
                    const SizedBox(width: 10),
                  ],
                  if (project.iosUrl != null)
                    Expanded(
                      child: _CardActionButton(
                        icon: FontAwesomeIcons.appStoreIos,
                        label: 'App Store',
                        primary: true,
                        onTap: () => onLaunchUrl(project.iosUrl!),
                      ),
                    ),
                  if (project.githubUrl != null)
                    Expanded(
                      child: _CardActionButton(
                        icon: FontAwesomeIcons.github,
                        label: 'View on GitHub',
                        primary: false,
                        onTap: () => onLaunchUrl(project.githubUrl!),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CardActionButton extends StatefulWidget {
  final FaIconData icon;
  final String label;
  final bool primary;
  final VoidCallback onTap;

  const _CardActionButton({
    required this.icon,
    required this.label,
    required this.primary,
    required this.onTap,
  });

  @override
  State<_CardActionButton> createState() => _CardActionButtonState();
}

class _CardActionButtonState extends State<_CardActionButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final bg = widget.primary
        ? (_hovered ? AppColors.pirateGold : AppColors.strawHatCrimson)
        : (_hovered ? AppColors.deepSea : AppColors.oceanNavy);
    final fg = widget.primary && _hovered
        ? AppColors.onPirateGold
        : Colors.white;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FaIcon(widget.icon, size: 13, color: fg),
              const SizedBox(width: 7),
              Flexible(
                child: Text(
                  widget.label,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.mono(
                    color: fg,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
