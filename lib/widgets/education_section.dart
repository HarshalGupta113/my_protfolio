import 'package:flutter/material.dart';
import '../models/education_item.dart';
import '../services/portfolio_repository.dart';
import 'grand_line_components.dart';
import 'visual_effects.dart';

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = AppBreakpoints.isMobile(context);
    final bool isCompact = AppBreakpoints.isCompact(context);

    return StreamBuilder<List<EducationItem>>(
      stream: PortfolioRepository.instance.watchEducation(),
      initialData: PortfolioRepository.defaultEducation,
      builder: (context, snapshot) {
        final items = snapshot.data ?? PortfolioRepository.defaultEducation;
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
                    for (var i = 0; i < items.length; i++) ...[
                      if (i > 0) const SizedBox(height: 20),
                      _buildCard(items[i], i),
                    ],
                  ],
                )
              else
                Column(
                  children: [
                    for (var i = 0; i < items.length; i += 2) ...[
                      if (i > 0) const SizedBox(height: 24),
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(child: _buildCard(items[i], i)),
                            const SizedBox(width: 24),
                            if (i + 1 < items.length)
                              Expanded(child: _buildCard(items[i + 1], i + 1))
                            else
                              const Expanded(child: SizedBox.shrink()),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCard(EducationItem item, int index) {
    return _TrainingScrollCard(
      position: index,
      badgeLabel: item.badgeLabel,
      badgeBg: item.highlight ? AppColors.strawHatCrimson : AppColors.oceanNavy,
      badgeFg: item.highlight ? Colors.white : AppColors.treasureGold,
      year: item.year,
      degree: item.degree,
      institute: item.institute,
      gradeLabel: item.gradeLabel,
      trailingIcon: item.icon,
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
