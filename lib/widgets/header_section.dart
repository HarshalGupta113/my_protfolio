import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/site_profile.dart';
import '../services/portfolio_repository.dart';
import 'grand_line_components.dart';
import 'nautical_artwork.dart';
import 'visual_effects.dart';

class HeaderSection extends StatelessWidget {
  final VoidCallback? onContactTap;
  final VoidCallback? onBountiesTap;
  final ValueNotifier<Offset> pointer;
  final ValueNotifier<double> scrollOffset;

  const HeaderSection({
    super.key,
    this.onContactTap,
    this.onBountiesTap,
    required this.pointer,
    required this.scrollOffset,
  });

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
    final reduce = Motion.reduce(context);
    final hPad = AppBreakpoints.horizontalPadding(context);

    return StreamBuilder<SiteProfile>(
      stream: PortfolioRepository.instance.watchProfile(),
      initialData: SiteProfile.defaults,
      builder: (context, snapshot) {
        final profile = snapshot.data ?? SiteProfile.defaults;
        return Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.oceanNavy, AppColors.deepSeaLow],
            ),
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: HeroParticles(enabled: !reduce, pointer: pointer),
              ),
              if (!isMobile)
                const Positioned(
                  right: -70,
                  top: 90,
                  child: IgnorePointer(
                    child: GrandLineCompassWatermark(size: 360),
                  ),
                ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: OceanHorizonScene(
                  enabled: !reduce,
                  height: isMobile ? 54 : 92,
                  showShip: !isMobile,
                ),
              ),
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1160),
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      hPad,
                      isCompact ? 96 : 132,
                      hPad,
                      isCompact ? 72 : 108,
                    ),
                    child: isCompact
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              _WantedPosterCard(
                                isMobile: isMobile,
                                reduce: reduce,
                                profile: profile,
                              ),
                              const SizedBox(height: 36),
                              _CaptainIntro(
                                isMobile: isMobile,
                                reduce: reduce,
                                profile: profile,
                                onBountiesTap: onBountiesTap,
                                onContactTap: onContactTap,
                                onLaunchUrl: _launchURL,
                              ),
                            ],
                          )
                        : Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                flex: 5,
                                child: Center(
                                  child: _WantedPosterCard(
                                    isMobile: isMobile,
                                    reduce: reduce,
                                    profile: profile,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 48),
                              Expanded(
                                flex: 7,
                                child: _CaptainIntro(
                                  isMobile: isMobile,
                                  reduce: reduce,
                                  profile: profile,
                                  onBountiesTap: onBountiesTap,
                                  onContactTap: onContactTap,
                                  onLaunchUrl: _launchURL,
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _WantedPosterCard extends StatelessWidget {
  final bool isMobile;
  final bool reduce;
  final SiteProfile profile;

  const _WantedPosterCard({
    required this.isMobile,
    required this.reduce,
    required this.profile,
  });

  @override
  Widget build(BuildContext context) {
    return HeroEntrance(
      index: 0,
      reduce: reduce,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: ParchmentCard(
          borderWidth: 4,
          showRivets: true,
          padding: const EdgeInsets.all(20),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.parchmentInk, width: 2),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'WANTED',
                  style: AppTypography.heading(
                    color: AppColors.onParchment,
                    fontSize: isMobile ? 32 : 40,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 4,
                    height: 1.0,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: Container(height: 2, color: AppColors.parchmentInk),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        'DEAD OR ALIVE',
                        style: AppTypography.mono(
                          color: AppColors.strawHatCrimson,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.8,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(height: 2, color: AppColors.parchmentInk),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                AspectRatio(
                  aspectRatio: 4 / 3,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.deepSea,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                        color: AppColors.parchmentInk,
                        width: 2,
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          'assets/images/wanted_portrait.jpg',
                          fit: BoxFit.cover,
                          alignment: Alignment.topCenter,
                          errorBuilder: (_, __, ___) =>
                              const CaptainWantedArtwork(),
                        ),
                        Positioned(
                          right: 8,
                          bottom: 8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.strawHatCrimson,
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(color: AppColors.pirateGold),
                            ),
                            child: Text(
                              'GRAND LINE',
                              style: AppTypography.mono(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1.0,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  profile.posterName,
                  textAlign: TextAlign.center,
                  style: AppTypography.heading(
                    color: AppColors.onParchment,
                    fontSize: isMobile ? 24 : 28,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.parchmentHigh,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: AppColors.ropeWood),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'BOUNTY',
                        style: AppTypography.mono(
                          color: AppColors.parchmentInk,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerRight,
                          child: Text(
                            profile.bounty,
                            style: AppTypography.heading(
                              color: AppColors.strawHatCrimson,
                              fontSize: isMobile ? 15 : 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  profile.division,
                  textAlign: TextAlign.center,
                  style: AppTypography.mono(
                    color: AppColors.parchmentMuted,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CaptainIntro extends StatelessWidget {
  final bool isMobile;
  final bool reduce;
  final SiteProfile profile;
  final VoidCallback? onBountiesTap;
  final VoidCallback? onContactTap;
  final Future<void> Function(String) onLaunchUrl;

  const _CaptainIntro({
    required this.isMobile,
    required this.reduce,
    required this.profile,
    required this.onBountiesTap,
    required this.onContactTap,
    required this.onLaunchUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HeroEntrance(
          index: 1,
          reduce: reduce,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.deepSea,
              borderRadius: BorderRadius.circular(9999),
              border: Border.all(color: AppColors.pirateGold),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.sailing_rounded,
                  color: AppColors.treasureGold,
                  size: 16,
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    profile.statusBadge,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.mono(
                      color: AppColors.treasureGold,
                      fontSize: isMobile ? 11 : 12,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        HeroEntrance(
          index: 2,
          reduce: reduce,
          child: Text(
            profile.headline,
            style: AppTypography.heading(
              color: AppColors.parchment,
              fontSize: isMobile ? 32 : 52,
              fontWeight: FontWeight.w800,
              height: 1.15,
              letterSpacing: -0.5,
            ),
          ),
        ),
        const SizedBox(height: 14),
        HeroEntrance(
          index: 3,
          reduce: reduce,
          child: Text(
            profile.subheadline,
            style: AppTypography.sans(
              color: AppColors.textSecondary,
              fontSize: 16,
              height: 1.65,
            ),
          ),
        ),
        const SizedBox(height: 26),
        HeroEntrance(
          index: 4,
          reduce: reduce,
          child: Wrap(
            spacing: 14,
            runSpacing: 12,
            children: [
              StitchButton(
                label: 'View Bounties',
                icon: Icons.workspace_premium_outlined,
                primary: true,
                onPressed: onBountiesTap ?? () {},
              ),
              StitchButton(
                label: 'Send Den Den Mushi',
                icon: Icons.call_outlined,
                primary: false,
                onPressed: onContactTap ?? () {},
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        HeroEntrance(
          index: 5,
          reduce: reduce,
          child: Container(
            padding: const EdgeInsets.only(top: 18),
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: AppColors.darkOutlineVariant),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _CoordStat(
                    value: profile.stat1Value,
                    label: profile.stat1Label,
                  ),
                ),
                Expanded(
                  child: _CoordStat(
                    value: profile.stat2Value,
                    label: profile.stat2Label,
                  ),
                ),
                Expanded(
                  child: _CoordStat(
                    value: profile.stat3Value,
                    label: profile.stat3Label,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),
        HeroEntrance(
          index: 6,
          reduce: reduce,
          child: Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              if (profile.githubUrl.isNotEmpty)
                _SocialPill(
                  icon: FontAwesomeIcons.github,
                  label: 'GitHub',
                  onTap: () => onLaunchUrl(profile.githubUrl),
                ),
              if (profile.linkedinUrl.isNotEmpty)
                _SocialPill(
                  icon: FontAwesomeIcons.linkedinIn,
                  label: 'LinkedIn',
                  onTap: () => onLaunchUrl(profile.linkedinUrl),
                ),
              if (profile.email.isNotEmpty)
                _SocialPill(
                  icon: FontAwesomeIcons.envelope,
                  label: 'Email',
                  onTap: () => onLaunchUrl('mailto:${profile.email}'),
                ),
              if (profile.resumeUrl.isNotEmpty)
                _SocialPill(
                  icon: FontAwesomeIcons.fileLines,
                  label: 'Resume',
                  onTap: () => onLaunchUrl(profile.resumeUrl),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CoordStat extends StatelessWidget {
  final String value;
  final String label;

  const _CoordStat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: AppTypography.heading(
            color: AppColors.treasureGold,
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: AppTypography.mono(
            color: AppColors.textSecondary,
            fontSize: 11,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.6,
          ),
        ),
      ],
    );
  }
}

class _SocialPill extends StatefulWidget {
  final FaIconData icon;
  final String label;
  final VoidCallback onTap;

  const _SocialPill({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  State<_SocialPill> createState() => _SocialPillState();
}

class _SocialPillState extends State<_SocialPill> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: _hovered ? AppColors.pirateGold : AppColors.deepSea,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: AppColors.pirateGold),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              FaIcon(
                widget.icon,
                size: 13,
                color: _hovered ? AppColors.onPirateGold : AppColors.parchment,
              ),
              const SizedBox(width: 7),
              Text(
                widget.label,
                style: AppTypography.mono(
                  color: _hovered
                      ? AppColors.onPirateGold
                      : AppColors.parchment,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
