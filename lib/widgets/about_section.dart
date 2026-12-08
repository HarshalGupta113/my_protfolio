import 'dart:async';

import 'package:flutter/material.dart';
import 'grand_line_components.dart';
import 'visual_effects.dart';

class AboutSection extends StatefulWidget {
  const AboutSection({super.key});

  @override
  State<AboutSection> createState() => _AboutSectionState();
}

class _AboutSectionState extends State<AboutSection> {
  static const _roles = [
    'Flutter & Dart Specialist',
    'Cross-Platform Navigator',
    'Mobile UI/UX Craftsman',
    'Android & REST API Builder',
  ];
  int _roleIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!mounted) return;
      setState(() => _roleIndex = (_roleIndex + 1) % _roles.length);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = AppBreakpoints.isMobile(context);
    final bool isCompact = AppBreakpoints.isCompact(context);

    return SectionContainer(
      backgroundColor: AppColors.oceanNavy,
      topDivider: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StitchSectionHeader(
            icon: Icons.explore_outlined,
            chapterLabel: "Chapter I · Ship's Log",
            title: 'The Navigator',
            isMobile: isMobile,
          ),
          const SizedBox(height: 28),
          ScrollReveal(
            style: RevealStyle.fadeUp,
            dy: 18,
            child: ParchmentCard(
              borderWidth: 4,
              showRivets: true,
              padding: EdgeInsets.all(isMobile ? 20 : 32),
              child: isCompact
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildBioNarrative(),
                        const SizedBox(height: 28),
                        _buildCaptainsStats(),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 7, child: _buildBioNarrative()),
                        const SizedBox(width: 32),
                        Expanded(flex: 5, child: _buildCaptainsStats()),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBioNarrative() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              'ACTIVE ROLE:',
              style: AppTypography.mono(
                color: AppColors.strawHatCrimson,
                fontSize: 12,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.8,
              ),
            ),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Container(
                key: ValueKey(_roleIndex),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: AppColors.oceanNavy,
                  borderRadius: BorderRadius.circular(9999),
                  border: Border.all(color: AppColors.pirateGold),
                ),
                child: Text(
                  _roles[_roleIndex],
                  style: AppTypography.mono(
                    color: AppColors.treasureGold,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          'Charting clean architecture from mobile screens to cloud backends.',
          style: AppTypography.heading(
            color: AppColors.onParchment,
            fontSize: 22,
            fontWeight: FontWeight.w700,
            height: 1.32,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          "I'm Harshal Naresh Gupta — a Flutter Developer and Software Engineer with a Master of Computer Application (MCA, 2025) from Guru Nanak Institute of Management Studies, Mumbai. Just as Nami charts unpredictable Grand Line currents, I turn product requirements into reliable, high-frame-rate mobile apps.",
          style: AppTypography.sans(
            color: AppColors.parchmentInk,
            fontSize: 15.5,
            height: 1.65,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          "From shipping production Flutter apps as a Software Engineer at Enpointe Global to building mobile experiences at Inovec, I focus on clean state management, REST API integrations, Agile delivery, and thorough unit testing.",
          style: AppTypography.sans(
            color: AppColors.parchmentMuted,
            fontSize: 14,
            height: 1.6,
          ),
        ),
      ],
    );
  }

  Widget _buildCaptainsStats() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.parchmentHigh,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.ropeWood, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.only(bottom: 10),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AppColors.ropeWood),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Captain's Stats",
                  style: AppTypography.heading(
                    color: AppColors.onParchment,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Icon(
                  Icons.military_tech_outlined,
                  color: AppColors.strawHatCrimson,
                  size: 22,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const _StatBar(
            label: 'Flutter & Dart Mastery',
            percentText: '92%',
            fraction: 0.92,
            barColor: AppColors.strawHatCrimson,
            valueColor: AppColors.strawHatCrimson,
          ),
          const SizedBox(height: 14),
          const _StatBar(
            label: 'REST APIs & Firebase',
            percentText: '88%',
            fraction: 0.88,
            barColor: AppColors.oceanNavy,
            valueColor: AppColors.oceanNavy,
          ),
          const SizedBox(height: 14),
          const _StatBar(
            label: 'UI Craft & Android',
            percentText: '90%',
            fraction: 0.90,
            barColor: AppColors.ropeWood,
            valueColor: AppColors.parchmentInk,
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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'HOME PORT',
                  style: AppTypography.mono(
                    color: AppColors.parchmentMuted,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  'Mumbai · Remote Ready',
                  style: AppTypography.mono(
                    color: AppColors.onParchment,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatBar extends StatelessWidget {
  final String label;
  final String percentText;
  final double fraction;
  final Color barColor;
  final Color valueColor;

  const _StatBar({
    required this.label,
    required this.percentText,
    required this.fraction,
    required this.barColor,
    required this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                label,
                style: AppTypography.mono(
                  color: AppColors.onParchment,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Text(
              percentText,
              style: AppTypography.mono(
                color: valueColor,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          height: 10,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.parchmentOutlineVariant,
            borderRadius: BorderRadius.circular(9999),
          ),
          clipBehavior: Clip.antiAlias,
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: fraction,
            child: Container(
              decoration: BoxDecoration(
                color: barColor,
                borderRadius: BorderRadius.circular(9999),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
