import 'package:flutter/material.dart';
import '../models/experience_item.dart';
import '../services/portfolio_repository.dart';
import 'grand_line_components.dart';
import 'visual_effects.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = AppBreakpoints.isMobile(context);

    return SectionContainer(
      backgroundColor: AppColors.oceanNavy,
      topDivider: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StitchSectionHeader(
            icon: Icons.route_outlined,
            chapterLabel: 'Chapter II · Log Pose Timeline',
            title: 'Grand Line Voyage Log',
            isMobile: isMobile,
          ),
          const SizedBox(height: 32),
          StreamBuilder<List<ExperienceItem>>(
            stream: PortfolioRepository.instance.watchExperiences(),
            initialData: PortfolioRepository.defaultExperiences,
            builder: (context, snapshot) {
              final milestones =
                  snapshot.data ?? PortfolioRepository.defaultExperiences;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var i = 0; i < milestones.length; i++)
                    _VoyageMilestoneTile(
                      index: i,
                      isLast: i == milestones.length - 1,
                      isMobile: isMobile,
                      milestone: milestones[i],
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

class _VoyageMilestoneTile extends StatelessWidget {
  final int index;
  final bool isLast;
  final bool isMobile;
  final ExperienceItem milestone;

  const _VoyageMilestoneTile({
    required this.index,
    required this.isLast,
    required this.isMobile,
    required this.milestone,
  });

  @override
  Widget build(BuildContext context) {
    return ScrollReveal(
      staggerIndex: index,
      style: RevealStyle.fadeUp,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: isMobile ? 32 : 44,
              child: Column(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: AppColors.oceanNavy,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: milestone.isCurrent
                            ? AppColors.treasureGold
                            : AppColors.pirateGold,
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      milestone.icon,
                      size: 16,
                      color: milestone.isCurrent
                          ? AppColors.treasureGold
                          : AppColors.pirateGold,
                    ),
                  ),
                  if (!isLast)
                    Expanded(
                      child: Container(
                        width: 2,
                        color: AppColors.pirateGold.withValues(alpha: 0.7),
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(width: isMobile ? 12 : 20),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(bottom: isLast ? 0 : 28),
                child: ParchmentCard(
                  borderWidth: 2,
                  padding: EdgeInsets.all(isMobile ? 18 : 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.only(bottom: 12),
                        decoration: const BoxDecoration(
                          border: Border(
                            bottom: BorderSide(color: AppColors.ropeWood),
                          ),
                        ),
                        child: Wrap(
                          spacing: 12,
                          runSpacing: 8,
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  milestone.role,
                                  style: AppTypography.heading(
                                    color: AppColors.onParchment,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  milestone.company,
                                  style: AppTypography.sans(
                                    color: AppColors.strawHatCrimson,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.oceanNavy,
                                borderRadius: BorderRadius.circular(9999),
                              ),
                              child: Text(
                                milestone.duration,
                                style: AppTypography.mono(
                                  color: milestone.isCurrent
                                      ? AppColors.treasureGold
                                      : AppColors.parchment,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      for (final bullet in milestone.bullets)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: Container(
                                  width: 5,
                                  height: 5,
                                  decoration: const BoxDecoration(
                                    color: AppColors.strawHatCrimson,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  bullet,
                                  style: AppTypography.sans(
                                    color: AppColors.parchmentInk,
                                    fontSize: 14,
                                    height: 1.55,
                                  ),
                                ),
                              ),
                            ],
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
  }
}
