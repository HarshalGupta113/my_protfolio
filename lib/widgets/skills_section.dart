import 'package:flutter/material.dart';
import 'grand_line_components.dart';
import 'visual_effects.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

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
            icon: Icons.bolt_outlined,
            chapterLabel: 'Chapter V · Combat Arsenal',
            title: 'Devil Fruit & Haki Abilities',
            isMobile: isMobile,
          ),
          const SizedBox(height: 32),
          if (isCompact)
            const Column(
              children: [
                _DevilFruitStackCard(),
                SizedBox(height: 24),
                _HakiMasteryCard(),
              ],
            )
          else
            const IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: _DevilFruitStackCard()),
                  SizedBox(width: 24),
                  Expanded(child: _HakiMasteryCard()),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _DevilFruitStackCard extends StatelessWidget {
  const _DevilFruitStackCard();

  @override
  Widget build(BuildContext context) {
    return ScrollReveal(
      staggerIndex: 0,
      style: RevealStyle.fadeUp,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.deepSea,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.ropeWood, width: 2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.only(bottom: 12),
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: AppColors.darkOutlineVariant),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.auto_awesome_outlined,
                        color: AppColors.treasureGold,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Devil Fruit Stack',
                        style: AppTypography.heading(
                          color: AppColors.parchment,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    'CORE TECH',
                    style: AppTypography.mono(
                      color: AppColors.treasureGold,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'PARAMECIA · MOBILE & LANGUAGES',
              style: AppTypography.mono(
                color: AppColors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            const Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _SkillPill(
                  label: 'Flutter',
                  bg: AppColors.pirateGold,
                  fg: AppColors.onPirateGold,
                  border: AppColors.ropeWood,
                ),
                _SkillPill(
                  label: 'Dart',
                  bg: AppColors.pirateGold,
                  fg: AppColors.onPirateGold,
                  border: AppColors.ropeWood,
                ),
                _SkillPill(
                  label: 'Kotlin',
                  bg: AppColors.parchment,
                  fg: AppColors.onParchment,
                  border: AppColors.ropeWood,
                ),
                _SkillPill(
                  label: 'Java',
                  bg: AppColors.parchment,
                  fg: AppColors.onParchment,
                  border: AppColors.ropeWood,
                ),
                _SkillPill(
                  label: 'Android',
                  bg: AppColors.parchment,
                  fg: AppColors.onParchment,
                  border: AppColors.ropeWood,
                ),
              ],
            ),
            const SizedBox(height: 22),
            Text(
              'LOGIA · DATABASES, APIS & TOOLS',
              style: AppTypography.mono(
                color: AppColors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            const Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _SkillPill(
                  label: 'Firebase',
                  bg: AppColors.strawHatCrimson,
                  fg: Colors.white,
                  border: AppColors.pirateGold,
                ),
                _SkillPill(
                  label: 'REST APIs',
                  bg: AppColors.strawHatCrimson,
                  fg: Colors.white,
                  border: AppColors.pirateGold,
                ),
                _SkillPill(
                  label: 'MySQL',
                  bg: AppColors.oceanNavy,
                  fg: AppColors.parchment,
                  border: AppColors.pirateGold,
                ),
                _SkillPill(
                  label: 'MongoDB',
                  bg: AppColors.oceanNavy,
                  fg: AppColors.parchment,
                  border: AppColors.pirateGold,
                ),
                _SkillPill(
                  label: 'Git & GitHub',
                  bg: AppColors.oceanNavy,
                  fg: AppColors.parchment,
                  border: AppColors.pirateGold,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SkillPill extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;
  final Color border;

  const _SkillPill({
    required this.label,
    required this.bg,
    required this.fg,
    required this.border,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(9999),
        border: Border.all(color: border),
      ),
      child: Text(
        label,
        style: AppTypography.mono(
          color: fg,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _HakiMasteryCard extends StatelessWidget {
  const _HakiMasteryCard();

  @override
  Widget build(BuildContext context) {
    return ScrollReveal(
      staggerIndex: 1,
      style: RevealStyle.fadeUp,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.deepSea,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.ropeWood, width: 2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.only(bottom: 12),
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: AppColors.darkOutlineVariant),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.shield_outlined,
                        color: AppColors.treasureGold,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Haki Mastery Tiers',
                        style: AppTypography.heading(
                          color: AppColors.parchment,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    'DISCIPLINE',
                    style: AppTypography.mono(
                      color: AppColors.treasureGold,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const _HakiRow(
              badge: "CONQUEROR'S",
              badgeBg: AppColors.hakiPurple,
              badgeFg: Colors.white,
              badgeBorder: AppColors.pirateGold,
              title: 'Problem-Solving & Clean Architecture',
              description:
                  'Designing modular cross-platform Flutter flows, state management, and scalable app structures.',
            ),
            const SizedBox(height: 12),
            const _HakiRow(
              badge: 'ARMAMENT',
              badgeBg: AppColors.strawHatCrimson,
              badgeFg: Colors.white,
              badgeBorder: AppColors.pirateGold,
              title: 'Unit Testing & Agile Methodology',
              description:
                  'Ensuring production stability through unit tests, structured code reviews, and sprint teamwork.',
            ),
            const SizedBox(height: 12),
            const _HakiRow(
              badge: 'OBSERVATION',
              badgeBg: AppColors.pirateGold,
              badgeFg: AppColors.onPirateGold,
              badgeBorder: AppColors.ropeWood,
              title: 'Performance & Adaptability',
              description:
                  'Optimizing UI responsiveness, hunting edge-case bugs, and adapting across mobile stacks.',
            ),
          ],
        ),
      ),
    );
  }
}

class _HakiRow extends StatelessWidget {
  final String badge;
  final Color badgeBg;
  final Color badgeFg;
  final Color badgeBorder;
  final String title;
  final String description;

  const _HakiRow({
    required this.badge,
    required this.badgeBg,
    required this.badgeFg,
    required this.badgeBorder,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.oceanNavy,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.darkOutlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: badgeBg,
              borderRadius: BorderRadius.circular(9999),
              border: Border.all(color: badgeBorder),
            ),
            child: Text(
              badge,
              style: AppTypography.mono(
                color: badgeFg,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: AppTypography.sans(
              color: AppColors.parchment,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: AppTypography.sans(
              color: AppColors.textSecondary,
              fontSize: 13.5,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
