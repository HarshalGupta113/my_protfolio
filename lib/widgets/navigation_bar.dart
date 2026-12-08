import 'package:flutter/material.dart';
import 'grand_line_components.dart';
import 'visual_effects.dart';

final ValueNotifier<double> _zeroScroll = ValueNotifier(0);

class PortfolioNavigationBar extends StatelessWidget {
  final Function(int) onSectionTap;
  final bool isMobileDrawer;
  final int activeIndex;
  final ValueNotifier<double>? scrollOffset;

  const PortfolioNavigationBar({
    super.key,
    required this.onSectionTap,
    this.isMobileDrawer = false,
    this.activeIndex = 0,
    this.scrollOffset,
  });

  static const _sections = [
    (index: 1, label: 'About'),
    (index: 2, label: 'Voyage'),
    (index: 3, label: 'Training'),
    (index: 4, label: 'Bounties'),
    (index: 5, label: 'Abilities'),
  ];

  @override
  Widget build(BuildContext context) {
    if (isMobileDrawer) {
      return ListView(
        padding: const EdgeInsets.only(top: 48, left: 16, right: 16),
        children: [
          Row(
            children: [
              const JollyRogerStrawHatEmblem(size: 40),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Harshal Gupta',
                    style: AppTypography.heading(
                      color: AppColors.parchment,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    'GRAND LINE DEV',
                    style: AppTypography.mono(
                      color: AppColors.pirateGold,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.4,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(color: AppColors.ropeWood, height: 1),
          const SizedBox(height: 12),
          _DrawerLink(
            label: 'Home',
            isActive: activeIndex == 0,
            onTap: () => onSectionTap(0),
          ),
          for (final item in _sections)
            _DrawerLink(
              label: item.label,
              isActive: activeIndex == item.index,
              onTap: () => onSectionTap(item.index),
            ),
          const SizedBox(height: 16),
          StitchButton(
            label: 'Send Den Den Mushi',
            expand: true,
            onPressed: () => onSectionTap(6),
          ),
        ],
      );
    }

    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: ValueListenableBuilder<double>(
        valueListenable: scrollOffset ?? _zeroScroll,
        builder: (context, offset, _) {
          final scrolled = offset > 24;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.oceanNavy.withValues(alpha: scrolled ? 0.96 : 0.92),
              border: const Border(
                bottom: BorderSide(color: AppColors.ropeWood, width: 2),
              ),
              boxShadow: scrolled
                  ? [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.4),
                        blurRadius: 16,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : const [],
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1160),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppBreakpoints.horizontalPadding(context),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Brand: Jolly Roger Straw Hat + Harshal Gupta
                      MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: GestureDetector(
                          onTap: () => onSectionTap(0),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const JollyRogerStrawHatEmblem(size: 44),
                              const SizedBox(width: 12),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Harshal Gupta',
                                    style: AppTypography.heading(
                                      color: AppColors.parchment,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700,
                                      height: 1.15,
                                    ),
                                  ),
                                  Text(
                                    'GRAND LINE DEV',
                                    style: AppTypography.mono(
                                      color: AppColors.pirateGold,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 1.4,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Desktop Navigation Links + Den Den Mushi CTA
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerRight,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              for (final item in _sections) ...[
                                _NavLink(
                                  label: item.label,
                                  isActive: activeIndex == item.index,
                                  onTap: () => onSectionTap(item.index),
                                ),
                                const SizedBox(width: 18),
                              ],
                              StitchButton(
                                label: 'Den Den Mushi',
                                onPressed: () => onSectionTap(6),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavLink({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final color = (widget.isActive || _hovered)
        ? AppColors.treasureGold
        : AppColors.parchment;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 150),
            style: AppTypography.mono(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
            ),
            child: Text(widget.label.toUpperCase()),
          ),
        ),
      ),
    );
  }
}

class _DrawerLink extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _DrawerLink({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(4),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: isActive
              ? AppColors.oceanNavy.withValues(alpha: 0.7)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          label.toUpperCase(),
          style: AppTypography.mono(
            color: isActive ? AppColors.treasureGold : AppColors.parchment,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.0,
          ),
        ),
      ),
    );
  }
}
