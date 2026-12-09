import 'package:flutter/material.dart';
import '../models/skill_item.dart';
import '../services/portfolio_repository.dart';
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

  static (Color bg, Color fg, Color border) _pillColors(String style) {
    switch (style) {
      case 'gold':
        return (AppColors.pirateGold, AppColors.onPirateGold, AppColors.ropeWood);
      case 'parchment':
        return (AppColors.parchment, AppColors.onParchment, AppColors.ropeWood);
      case 'crimson':
        return (AppColors.strawHatCrimson, Colors.white, AppColors.pirateGold);
      case 'navy':
      default:
        return (AppColors.oceanNavy, AppColors.parchment, AppColors.pirateGold);
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<SkillItem>>(
      stream: PortfolioRepository.instance.watchSkills(),
      initialData: PortfolioRepository.defaultSkills,
      builder: (context, snapshot) {
        final skills = snapshot.data ?? PortfolioRepository.defaultSkills;
        final paramecia =
            skills.where((s) => s.group == 'paramecia').toList();
        final logia = skills.where((s) => s.group != 'paramecia').toList();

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
                if (paramecia.isNotEmpty) ...[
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
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: paramecia.map((s) {
                      final (bg, fg, border) = _pillColors(s.style);
                      return _SkillPill(
                        label: s.label,
                        bg: bg,
                        fg: fg,
                        border: border,
                      );
                    }).toList(),
                  ),
                ],
                if (logia.isNotEmpty) ...[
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
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: logia.map((s) {
                      final (bg, fg, border) = _pillColors(s.style);
                      return _SkillPill(
                        label: s.label,
                        bg: bg,
                        fg: fg,
                        border: border,
                      );
                    }).toList(),
                  ),
                ],
              ],
            ),
          ),
        );
      },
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

  static (Color bg, Color fg, Color border) _tierColors(String tierStyle) {
    switch (tierStyle) {
      case 'purple':
        return (AppColors.hakiPurple, Colors.white, AppColors.pirateGold);
      case 'crimson':
        return (AppColors.strawHatCrimson, Colors.white, AppColors.pirateGold);
      case 'gold':
      default:
        return (AppColors.pirateGold, AppColors.onPirateGold, AppColors.ropeWood);
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<HakiTierItem>>(
      stream: PortfolioRepository.instance.watchHakiTiers(),
      initialData: PortfolioRepository.defaultHakiTiers,
      builder: (context, snapshot) {
        final tiers = snapshot.data ?? PortfolioRepository.defaultHakiTiers;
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
                for (var i = 0; i < tiers.length; i++) ...[
                  if (i > 0) const SizedBox(height: 12),
                  Builder(
                    builder: (_) {
                      final t = tiers[i];
                      final (bg, fg, border) = _tierColors(t.tierStyle);
                      return _HakiRow(
                        badge: t.badge,
                        badgeBg: bg,
                        badgeFg: fg,
                        badgeBorder: border,
                        title: t.title,
                        description: t.description,
                      );
                    },
                  ),
                ],
              ],
            ),
          ),
        );
      },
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
