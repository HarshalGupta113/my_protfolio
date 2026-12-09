import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import '../models/site_profile.dart';
import '../services/portfolio_repository.dart';
import 'grand_line_components.dart';
import 'visual_effects.dart';

class ContactSection extends StatefulWidget {
  final VoidCallback? onBackToTop;

  const ContactSection({super.key, this.onBackToTop});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();
  bool _sending = false;
  bool _sentSuccess = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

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

  Future<void> _submitForm(BuildContext context, String inbox) async {
    if (_sending || !_formKey.currentState!.validate()) return;

    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final message = _messageController.text.trim();

    setState(() {
      _sending = true;
      _sentSuccess = false;
    });

    var delivered = false;
    try {
      final response = await http
          .post(
            Uri.parse('https://formsubmit.co/ajax/$inbox'),
            headers: const {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode({
              'name': name,
              'email': email,
              '_replyto': email,
              '_subject': 'Grand Line Dispatch from $name',
              'message': message,
              '_template': 'table',
              '_captcha': 'false',
            }),
          )
          .timeout(const Duration(seconds: 20));

      if (response.statusCode >= 200 && response.statusCode < 300) {
        delivered = true;
      }
    } catch (_) {
      delivered = false;
    }

    if (!context.mounted) return;
    setState(() {
      _sending = false;
      _sentSuccess = delivered;
    });

    if (delivered) {
      _nameController.clear();
      _emailController.clear();
      _messageController.clear();
      return;
    }

    final mailto = Uri.encodeFull(
      'mailto:$inbox?subject=Grand Line Dispatch from $name&body='
      'Name: $name\nEmail: $email\n\n$message',
    );
    await _launchURL(mailto);
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = AppBreakpoints.isMobile(context);
    final bool isCompact = AppBreakpoints.isCompact(context);

    return StreamBuilder<SiteProfile>(
      stream: PortfolioRepository.instance.watchProfile(),
      initialData: SiteProfile.defaults,
      builder: (context, snapshot) {
        final profile = snapshot.data ?? SiteProfile.defaults;
        return Column(
          children: [
            SectionContainer(
              backgroundColor: AppColors.oceanNavy,
              topDivider: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  StitchSectionHeader(
                    icon: Icons.call_outlined,
                    chapterLabel: 'Chapter VI · Open Frequency',
                    title: 'Send a Den Den Mushi',
                    isMobile: isMobile,
                  ),
                  const SizedBox(height: 32),
                  if (isCompact)
                    Column(
                      children: [
                        _buildHailShipPanel(profile),
                        const SizedBox(height: 24),
                        _buildDispatchFormPanel(context, isMobile, profile.email),
                      ],
                    )
                  else
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(flex: 5, child: _buildHailShipPanel(profile)),
                          const SizedBox(width: 28),
                          Expanded(
                            flex: 7,
                            child: _buildDispatchFormPanel(
                              context,
                              isMobile,
                              profile.email,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            _StitchFooter(onBackToTop: widget.onBackToTop),
          ],
        );
      },
    );
  }

  Widget _buildHailShipPanel(SiteProfile profile) {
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
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AspectRatio(
                  aspectRatio: 4 / 3,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.oceanNavy,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: AppColors.pirateGold, width: 2),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(
                      'assets/images/den_den_mushi.jpg',
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          const DenDenMushiArtwork(),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  profile.contactHeadline,
                  style: AppTypography.heading(
                    color: AppColors.parchment,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  profile.contactSubtext,
                  style: AppTypography.sans(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                    height: 1.6,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.only(top: 16),
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: AppColors.darkOutlineVariant),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: () => _launchURL('mailto:${profile.email}'),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.mail_outline_rounded,
                            color: AppColors.treasureGold,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              profile.email,
                              style: AppTypography.mono(
                                color: AppColors.treasureGold,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      if (profile.githubUrl.isNotEmpty)
                        _LinkChip(
                          icon: FontAwesomeIcons.github,
                          label: 'GitHub',
                          onTap: () => _launchURL(profile.githubUrl),
                        ),
                      if (profile.linkedinUrl.isNotEmpty)
                        _LinkChip(
                          icon: FontAwesomeIcons.linkedinIn,
                          label: 'LinkedIn',
                          onTap: () => _launchURL(profile.linkedinUrl),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDispatchFormPanel(
    BuildContext context,
    bool isMobile,
    String inbox,
  ) {
    return ScrollReveal(
      staggerIndex: 1,
      style: RevealStyle.fadeUp,
      child: ParchmentCard(
        borderWidth: 4,
        showRivets: true,
        padding: EdgeInsets.all(isMobile ? 20 : 28),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(bottom: 12),
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: AppColors.ropeWood, width: 2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Bottle-Mail Dispatch',
                      style: AppTypography.heading(
                        color: AppColors.onParchment,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Purr-purr-purr... Gacha! Leave your coordinates below.',
                      style: AppTypography.sans(
                        color: AppColors.parchmentMuted,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              if (isMobile) ...[
                _buildField(
                  label: 'YOUR NAME',
                  hint: 'Monkey D. Luffy',
                  controller: _nameController,
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Enter your name' : null,
                ),
                const SizedBox(height: 14),
                _buildField(
                  label: 'EMAIL FREQUENCY',
                  hint: 'captain@grandline.dev',
                  controller: _emailController,
                  prefixIcon: Icons.mail_outline_rounded,
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Enter your email';
                    }
                    if (!v.contains('@')) return 'Enter a valid email';
                    return null;
                  },
                ),
              ] else
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _buildField(
                        label: 'YOUR NAME',
                        hint: 'Monkey D. Luffy',
                        controller: _nameController,
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Enter your name'
                            : null,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: _buildField(
                        label: 'EMAIL FREQUENCY',
                        hint: 'captain@grandline.dev',
                        controller: _emailController,
                        prefixIcon: Icons.mail_outline_rounded,
                        keyboardType: TextInputType.emailAddress,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Enter your email';
                          }
                          if (!v.contains('@')) return 'Enter a valid email';
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: 14),
              _buildField(
                label: 'MESSAGE SCROLL',
                hint: 'Tell me about your Flutter app, team, or quest...',
                controller: _messageController,
                maxLines: 4,
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Enter your message'
                    : null,
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 16,
                runSpacing: 10,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  StitchButton(
                    label: _sending ? 'Transmitting...' : 'Transmit Signal',
                    icon: Icons.send_outlined,
                    primary: true,
                    onPressed: () => _submitForm(context, inbox),
                  ),
                  if (_sentSuccess)
                    Text(
                      'Signal received! Den Den Mushi dispatched.',
                      style: AppTypography.mono(
                        color: AppColors.strawHatCrimson,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField({
    required String label,
    required String hint,
    required TextEditingController controller,
    IconData? prefixIcon,
    int maxLines = 1,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.mono(
            color: AppColors.onParchment,
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          validator: validator,
          style: AppTypography.sans(
            color: AppColors.onParchment,
            fontSize: 14,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTypography.sans(
              color: AppColors.parchmentMuted.withValues(alpha: 0.75),
              fontSize: 14,
            ),
            prefixIcon: prefixIcon != null
                ? Icon(prefixIcon, color: AppColors.ropeWood, size: 18)
                : null,
            filled: true,
            fillColor: AppColors.parchmentLowest,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
              borderSide: const BorderSide(color: AppColors.ropeWood, width: 2),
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
                width: 2,
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
              borderSide: const BorderSide(
                color: AppColors.strawHatCrimson,
                width: 2,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _LinkChip extends StatefulWidget {
  final FaIconData icon;
  final String label;
  final VoidCallback onTap;

  const _LinkChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  State<_LinkChip> createState() => _LinkChipState();
}

class _LinkChipState extends State<_LinkChip> {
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
            color: _hovered ? AppColors.pirateGold : AppColors.oceanNavy,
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

class _StitchFooter extends StatelessWidget {
  final VoidCallback? onBackToTop;

  const _StitchFooter({this.onBackToTop});

  @override
  Widget build(BuildContext context) {
    final hPad = AppBreakpoints.horizontalPadding(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 24),
      decoration: const BoxDecoration(
        color: AppColors.deepSea,
        border: Border(top: BorderSide(color: AppColors.ropeWood, width: 2)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1160),
          child: Wrap(
            spacing: 16,
            runSpacing: 12,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                '© 2026 Harshal Gupta · Charted across the Grand Line with Flutter.',
                style: AppTypography.sans(
                  color: AppColors.textSecondary,
                  fontSize: 13.5,
                ),
              ),
              Wrap(
                spacing: 20,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: () => Navigator.of(context).pushNamed('/admin'),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.lock_outline_rounded,
                            color: AppColors.textMuted,
                            size: 14,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'ADMIN',
                            style: AppTypography.mono(
                              color: AppColors.textMuted,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: onBackToTop,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "BACK TO CROW'S NEST",
                            style: AppTypography.mono(
                              color: AppColors.treasureGold,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.arrow_upward_rounded,
                            color: AppColors.treasureGold,
                            size: 16,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
