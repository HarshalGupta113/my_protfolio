import 'package:flutter/material.dart';
import 'grand_line_components.dart';
import 'visual_effects.dart';

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = AppBreakpoints.isMobile(context);
    final bool isCompact = AppBreakpoints.isCompact(context);

    final mcaCard = _TrainingScrollCard(
      position: 0,
      badgeLabel: 'Academic Scroll',
      badgeBg: AppColors.strawHatCrimson,
      badgeFg: Colors.white,
      year: '2025',
      degree: 'Master of Computer Application (MCA)',
      institute:
          'Guru Nanak Institute of Management Studies, Mumbai — Completed advanced coursework in mobile computing, software engineering, and distributed systems.',
      gradeLabel: 'Sem I: 8.57 · Sem II: 8.36 · Sem III: 8.2',
      trailingIcon: Icons.school_outlined,
    );

    final bscCard = _TrainingScrollCard(
      position: 1,
      badgeLabel: 'Grand Line Trials',
      badgeBg: AppColors.oceanNavy,
      badgeFg: AppColors.treasureGold,
      year: '2022',
      degree: 'Bachelors in Computer Science',
      institute:
          'N.G Acharya D.K Marathe College — Built strong foundations in Data Structures, Algorithms, Databases, and Object-Oriented Programming.',
      gradeLabel: '7.98 CGPI · First Class',
      trailingIcon: Icons.verified_outlined,
    );

    return SectionContainer(
      backgroundColor: AppColors.oceanNavy,
      topDivider: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StitchSectionHeader(
            icon: Icons.menu_book_outlined,
            chapterLabel: 'Chapter III · Two-Year Timeskip',
            title: 'Training Arc',
            isMobile: isMobile,
          ),
          const SizedBox(height: 32),
          if (isCompact)
            Column(
              children: [
                mcaCard,
                const SizedBox(height: 20),
                bscCard,
              ],
            )
          else
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: mcaCard),
                  const SizedBox(width: 24),
                  Expanded(child: bscCard),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _TrainingScrollCard extends StatelessWidget {
  final int position;
  final String badgeLabel;
  final Color badgeBg;
  final Color badgeFg;
  final String year;
  final String degree;
  final String institute;
  final String gradeLabel;
  final IconData trailingIcon;

  const _TrainingScrollCard({
    required this.position,
    required this.badgeLabel,
    required this.badgeBg,
    required this.badgeFg,
    required this.year,
    required this.degree,
    required this.institute,
    required this.gradeLabel,
    required this.trailingIcon,
  });

  @override
  Widget build(BuildContext context) {
    return ScrollReveal(
      staggerIndex: position,
      style: RevealStyle.fadeUp,
      child: ParchmentCard(
        borderWidth: 2,
        enableHoverLift: true,
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: badgeBg,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        badgeLabel.toUpperCase(),
                        style: AppTypography.mono(
                          color: badgeFg,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      year,
                      style: AppTypography.mono(
                        color: AppColors.parchmentInk,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  degree,
                  style: AppTypography.heading(
                    color: AppColors.onParchment,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  institute,
                  style: AppTypography.sans(
                    color: AppColors.parchmentInk,
                    fontSize: 14,
                    height: 1.55,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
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
                  Flexible(
                    child: Text(
                      gradeLabel,
                      style: AppTypography.mono(
                        color: AppColors.onParchment,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Icon(trailingIcon, color: AppColors.ropeWood, size: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
