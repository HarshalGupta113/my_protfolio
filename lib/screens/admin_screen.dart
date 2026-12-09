import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../models/experience_item.dart';
import '../models/project_item.dart';
import '../services/portfolio_repository.dart';
import '../widgets/grand_line_components.dart';
import '../widgets/visual_effects.dart';
import 'admin_content_tabs.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = PortfolioRepository.instance;

    if (!repo.isFirebaseReady) {
      return _SetupRequiredView(
        onBack: () => Navigator.of(context).pushReplacementNamed('/'),
      );
    }

    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: AppColors.oceanNavy,
            body: Center(
              child: CircularProgressIndicator(color: AppColors.pirateGold),
            ),
          );
        }

        final user = snapshot.data;
        if (user == null) {
          return _AdminLoginView(
            onBack: () => Navigator.of(context).pushReplacementNamed('/'),
          );
        }

        return _AdminDashboardView(
          user: user,
          onBack: () => Navigator.of(context).pushReplacementNamed('/'),
        );
      },
    );
  }
}

class _SetupRequiredView extends StatelessWidget {
  final VoidCallback onBack;
  const _SetupRequiredView({required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.oceanNavy,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: ParchmentCard(
              borderWidth: 4,
              showRivets: true,
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.settings_suggest_outlined,
                        color: AppColors.strawHatCrimson,
                        size: 28,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Firebase Setup Required',
                          style: AppTypography.heading(
                            color: AppColors.onParchment,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Your portfolio is currently running with local fallback data. '
                    'To enable the Admin Panel and live Firestore sync:',
                    style: AppTypography.sans(
                      color: AppColors.parchmentInk,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.oceanNavy,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: SelectableText(
                      '1. flutter pub get\n'
                      '2. flutterfire configure\n'
                      '3. Enable Email/Password Auth & Firestore in Firebase Console\n'
                      '4. See FIREBASE_SETUP.md for security rules',
                      style: AppTypography.mono(
                        color: AppColors.treasureGold,
                        fontSize: 12,
                        height: 1.6,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: onBack,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.strawHatCrimson,
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.arrow_back_rounded, size: 18),
                    label: const Text('Back to Portfolio'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AdminLoginView extends StatefulWidget {
  final VoidCallback onBack;
  const _AdminLoginView({required this.onBack});

  @override
  State<_AdminLoginView> createState() => _AdminLoginViewState();
}

class _AdminLoginViewState extends State<_AdminLoginView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _obscurePassword = true;
  String? _error;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
    } on FirebaseAuthException catch (e) {
      setState(() {
        _error = e.message ?? 'Authentication failed.';
      });
    } catch (e) {
      setState(() {
        _error = 'Unexpected error: $e';
      });
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.oceanNavy,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: ParchmentCard(
              borderWidth: 4,
              showRivets: true,
              padding: const EdgeInsets.all(28),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.lock_outline_rounded,
                          color: AppColors.strawHatCrimson,
                          size: 26,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            "Captain's Quarters",
                            style: AppTypography.heading(
                              color: AppColors.onParchment,
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Sign in with your Firebase Admin account to manage portfolio data.',
                      style: AppTypography.sans(
                        color: AppColors.parchmentMuted,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      style: AppTypography.sans(color: AppColors.onParchment),
                      decoration: _adminInputDecoration(
                        label: 'Admin Email',
                        hint: 'you@example.com',
                        icon: Icons.email_outlined,
                      ),
                      validator: (v) => (v == null || !v.contains('@'))
                          ? 'Enter a valid email'
                          : null,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      style: AppTypography.sans(color: AppColors.onParchment),
                      onFieldSubmitted: (_) => _signIn(),
                      decoration: _adminInputDecoration(
                        label: 'Password',
                        hint: '••••••••',
                        icon: Icons.key_outlined,
                        suffix: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: AppColors.ropeWood,
                          ),
                          onPressed: () => setState(
                            () => _obscurePassword = !_obscurePassword,
                          ),
                        ),
                      ),
                      validator: (v) => (v == null || v.isEmpty)
                          ? 'Enter your password'
                          : null,
                    ),
                    if (_error != null) ...[
                      const SizedBox(height: 14),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.strawHatCrimson.withValues(
                            alpha: 0.12,
                          ),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: AppColors.strawHatCrimson),
                        ),
                        child: Text(
                          _error!,
                          style: AppTypography.sans(
                            color: AppColors.strawHatCrimson,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _isLoading ? null : _signIn,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.strawHatCrimson,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: _isLoading
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Text('Sign In to Admin Panel'),
                    ),
                    const SizedBox(height: 10),
                    TextButton.icon(
                      onPressed: widget.onBack,
                      icon: const Icon(
                        Icons.arrow_back_rounded,
                        size: 16,
                        color: AppColors.onParchment,
                      ),
                      label: Text(
                        'Back to Portfolio',
                        style: AppTypography.sans(
                          color: AppColors.onParchment,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AdminDashboardView extends StatelessWidget {
  final User user;
  final VoidCallback onBack;

  const _AdminDashboardView({required this.user, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        backgroundColor: AppColors.oceanNavy,
        appBar: AppBar(
          backgroundColor: AppColors.deepSea,
          foregroundColor: AppColors.parchment,
          elevation: 0,
          title: Row(
            children: [
              const Icon(
                Icons.explore_outlined,
                color: AppColors.treasureGold,
                size: 22,
              ),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  "Captain's Log · Admin",
                  style: AppTypography.heading(
                    color: AppColors.parchment,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          actions: [
            if (MediaQuery.of(context).size.width >= 640)
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: Text(
                    user.email ?? '',
                    style: AppTypography.mono(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            TextButton.icon(
              onPressed: onBack,
              icon: const Icon(
                Icons.public_rounded,
                size: 18,
                color: AppColors.treasureGold,
              ),
              label: Text(
                'Live Site',
                style: AppTypography.mono(
                  color: AppColors.treasureGold,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            IconButton(
              tooltip: 'Sign Out',
              onPressed: () => FirebaseAuth.instance.signOut(),
              icon: const Icon(Icons.logout_rounded, color: AppColors.parchment),
            ),
            const SizedBox(width: 8),
          ],
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.center,
            indicatorColor: AppColors.treasureGold,
            labelColor: AppColors.treasureGold,
            unselectedLabelColor: AppColors.textSecondary,
            labelStyle: AppTypography.mono(
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
            tabs: const [
              Tab(icon: Icon(Icons.route_outlined), text: 'EXPERIENCES'),
              Tab(icon: Icon(Icons.payments_outlined), text: 'PROJECTS'),
              Tab(icon: Icon(Icons.bolt_outlined), text: 'SKILLS'),
              Tab(icon: Icon(Icons.menu_book_outlined), text: 'EDUCATION'),
              Tab(icon: Icon(Icons.badge_outlined), text: 'PROFILE & CONTACT'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _ExperiencesAdminTab(),
            _ProjectsAdminTab(),
            SkillsAdminTab(),
            EducationAdminTab(),
            ProfileAdminTab(),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// EXPERIENCES CRUD TAB
// =============================================================================

class _ExperiencesAdminTab extends StatelessWidget {
  const _ExperiencesAdminTab();

  @override
  Widget build(BuildContext context) {
    final repo = PortfolioRepository.instance;

    return StreamBuilder<List<ExperienceItem>>(
      stream: repo.watchExperiencesAdmin(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _ErrorState(message: '${snapshot.error}');
        }
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.pirateGold),
          );
        }

        final items = snapshot.data!;

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      'Work Experience (${items.length})',
                      style: AppTypography.heading(
                        color: AppColors.parchment,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        if (items.isEmpty)
                          OutlinedButton.icon(
                            onPressed: () => _seedExperiences(context),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.treasureGold,
                              side: const BorderSide(
                                color: AppColors.pirateGold,
                              ),
                            ),
                            icon: const Icon(Icons.cloud_upload_outlined, size: 18),
                            label: const Text('Seed Default Experiences'),
                          ),
                        ElevatedButton.icon(
                          onPressed: () => _openExperienceForm(
                            context,
                            nextOrder: items.length,
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.strawHatCrimson,
                            foregroundColor: Colors.white,
                          ),
                          icon: const Icon(Icons.add_rounded, size: 18),
                          label: const Text('Add Experience'),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                if (items.isEmpty)
                  _EmptyState(
                    title: 'No experiences in Firestore yet',
                    subtitle:
                        'Click "Seed Default Experiences" to import your existing timeline, or "Add Experience" to create a new one.',
                  )
                else
                  for (final item in items)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: ParchmentCard(
                        borderWidth: 2,
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 36,
                                  height: 36,
                                  decoration: BoxDecoration(
                                    color: AppColors.oceanNavy,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: AppColors.pirateGold,
                                    ),
                                  ),
                                  child: Icon(
                                    item.icon,
                                    size: 18,
                                    color: AppColors.treasureGold,
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Wrap(
                                        spacing: 8,
                                        runSpacing: 6,
                                        crossAxisAlignment:
                                            WrapCrossAlignment.center,
                                        children: [
                                          Text(
                                            item.role,
                                            style: AppTypography.heading(
                                              color: AppColors.onParchment,
                                              fontSize: 18,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          if (item.isCurrent)
                                            _Badge(
                                              label: 'CURRENT',
                                              bg: AppColors.strawHatCrimson,
                                              fg: Colors.white,
                                            ),
                                          _Badge(
                                            label: 'ORDER ${item.order}',
                                            bg: AppColors.oceanNavy,
                                            fg: AppColors.treasureGold,
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        '${item.company} · ${item.duration}',
                                        style: AppTypography.sans(
                                          color: AppColors.strawHatCrimson,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  tooltip: 'Edit',
                                  onPressed: () => _openExperienceForm(
                                    context,
                                    existing: item,
                                  ),
                                  icon: const Icon(
                                    Icons.edit_outlined,
                                    color: AppColors.oceanNavy,
                                  ),
                                ),
                                IconButton(
                                  tooltip: 'Delete',
                                  onPressed: () =>
                                      _confirmDeleteExperience(context, item),
                                  icon: const Icon(
                                    Icons.delete_outline_rounded,
                                    color: AppColors.strawHatCrimson,
                                  ),
                                ),
                              ],
                            ),
                            if (item.bullets.isNotEmpty) ...[
                              const SizedBox(height: 10),
                              for (final b in item.bullets)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Text(
                                    '• $b',
                                    style: AppTypography.sans(
                                      color: AppColors.parchmentInk,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                            ],
                          ],
                        ),
                      ),
                    ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _seedExperiences(BuildContext context) async {
    try {
      await PortfolioRepository.instance.seedDefaultExperiences();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Default experiences saved to Firestore!')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to seed: $e')),
        );
      }
    }
  }

  Future<void> _openExperienceForm(
    BuildContext context, {
    ExperienceItem? existing,
    int nextOrder = 0,
  }) async {
    await showDialog<void>(
      context: context,
      builder: (_) => _ExperienceFormDialog(
        existing: existing,
        defaultOrder: nextOrder,
      ),
    );
  }

  Future<void> _confirmDeleteExperience(
    BuildContext context,
    ExperienceItem item,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.parchment,
        title: Text(
          'Delete Experience?',
          style: AppTypography.heading(color: AppColors.onParchment),
        ),
        content: Text(
          'Remove "${item.role}" at "${item.company}" from Firestore?',
          style: AppTypography.sans(color: AppColors.parchmentInk),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.strawHatCrimson,
              foregroundColor: Colors.white,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await PortfolioRepository.instance.deleteExperience(item.id);
    }
  }
}

class _ExperienceFormDialog extends StatefulWidget {
  final ExperienceItem? existing;
  final int defaultOrder;

  const _ExperienceFormDialog({this.existing, required this.defaultOrder});

  @override
  State<_ExperienceFormDialog> createState() => _ExperienceFormDialogState();
}

class _ExperienceFormDialogState extends State<_ExperienceFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _roleCtrl;
  late final TextEditingController _companyCtrl;
  late final TextEditingController _durationCtrl;
  late final TextEditingController _orderCtrl;
  late final TextEditingController _bulletsCtrl;
  late String _iconKey;
  late bool _isCurrent;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _roleCtrl = TextEditingController(text: e?.role ?? '');
    _companyCtrl = TextEditingController(text: e?.company ?? '');
    _durationCtrl = TextEditingController(text: e?.duration ?? '');
    _orderCtrl = TextEditingController(
      text: (e?.order ?? widget.defaultOrder).toString(),
    );
    _bulletsCtrl = TextEditingController(text: e?.bullets.join('\n') ?? '');
    _iconKey = e?.iconKey ?? 'navigation';
    _isCurrent = e?.isCurrent ?? false;
  }

  @override
  void dispose() {
    _roleCtrl.dispose();
    _companyCtrl.dispose();
    _durationCtrl.dispose();
    _orderCtrl.dispose();
    _bulletsCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _isSaving = true);

    final bullets = _bulletsCtrl.text
        .split('\n')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();

    final item = ExperienceItem(
      id: widget.existing?.id ?? '',
      role: _roleCtrl.text.trim(),
      company: _companyCtrl.text.trim(),
      duration: _durationCtrl.text.trim(),
      isCurrent: _isCurrent,
      iconKey: _iconKey,
      bullets: bullets,
      order: int.tryParse(_orderCtrl.text.trim()) ?? 0,
    );

    try {
      final repo = PortfolioRepository.instance;
      if (widget.existing == null) {
        await repo.addExperience(item);
      } else {
        await repo.updateExperience(item);
      }
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to save: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existing != null;
    return AlertDialog(
      backgroundColor: AppColors.parchment,
      title: Text(
        isEditing ? 'Edit Experience' : 'Add Experience',
        style: AppTypography.heading(
          color: AppColors.onParchment,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
      content: SizedBox(
        width: 520,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _roleCtrl,
                  style: AppTypography.sans(color: AppColors.onParchment),
                  decoration: _adminInputDecoration(
                    label: 'Role / Title',
                    hint: 'e.g. Senior Flutter Engineer',
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _companyCtrl,
                  style: AppTypography.sans(color: AppColors.onParchment),
                  decoration: _adminInputDecoration(
                    label: 'Company & Type',
                    hint: 'e.g. Acme Corp · Full-time',
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: TextFormField(
                        controller: _durationCtrl,
                        style: AppTypography.sans(color: AppColors.onParchment),
                        decoration: _adminInputDecoration(
                          label: 'Duration',
                          hint: 'e.g. Sep 2025 — Present',
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'Required'
                            : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _orderCtrl,
                        keyboardType: TextInputType.number,
                        style: AppTypography.sans(color: AppColors.onParchment),
                        decoration: _adminInputDecoration(
                          label: 'Order (0 = top)',
                          hint: '0',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: ExperienceItem.iconOptions.containsKey(_iconKey)
                      ? _iconKey
                      : 'work',
                  dropdownColor: AppColors.parchment,
                  style: AppTypography.sans(color: AppColors.onParchment),
                  decoration: _adminInputDecoration(
                    label: 'Timeline Icon',
                    hint: 'Select icon',
                  ),
                  items: ExperienceItem.iconOptions.entries.map((entry) {
                    return DropdownMenuItem(
                      value: entry.key,
                      child: Row(
                        children: [
                          Icon(entry.value, size: 18, color: AppColors.ropeWood),
                          const SizedBox(width: 8),
                          Text(entry.key),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _iconKey = v);
                  },
                ),
                const SizedBox(height: 8),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    'Currently working here',
                    style: AppTypography.sans(
                      color: AppColors.onParchment,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  activeThumbColor: AppColors.strawHatCrimson,
                  value: _isCurrent,
                  onChanged: (v) => setState(() => _isCurrent = v),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _bulletsCtrl,
                  maxLines: 5,
                  style: AppTypography.sans(color: AppColors.onParchment),
                  decoration: _adminInputDecoration(
                    label: 'Key Highlights (one bullet per line)',
                    hint: 'Built cross-platform features...\nIntegrated REST APIs...',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isSaving ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _isSaving ? null : _save,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.strawHatCrimson,
            foregroundColor: Colors.white,
          ),
          child: _isSaving
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : Text(isEditing ? 'Save Changes' : 'Create'),
        ),
      ],
    );
  }
}

// =============================================================================
// PROJECTS CRUD TAB
// =============================================================================

class _ProjectsAdminTab extends StatelessWidget {
  const _ProjectsAdminTab();

  @override
  Widget build(BuildContext context) {
    final repo = PortfolioRepository.instance;

    return StreamBuilder<List<ProjectItem>>(
      stream: repo.watchProjectsAdmin(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _ErrorState(message: '${snapshot.error}');
        }
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.pirateGold),
          );
        }

        final items = snapshot.data!;

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      'Projects (${items.length})',
                      style: AppTypography.heading(
                        color: AppColors.parchment,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        if (items.isEmpty)
                          OutlinedButton.icon(
                            onPressed: () => _seedProjects(context),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.treasureGold,
                              side: const BorderSide(
                                color: AppColors.pirateGold,
                              ),
                            ),
                            icon: const Icon(Icons.cloud_upload_outlined, size: 18),
                            label: const Text('Seed Default Projects'),
                          ),
                        ElevatedButton.icon(
                          onPressed: () => _openProjectForm(
                            context,
                            nextOrder: items.length,
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.strawHatCrimson,
                            foregroundColor: Colors.white,
                          ),
                          icon: const Icon(Icons.add_rounded, size: 18),
                          label: const Text('Add Project'),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                if (items.isEmpty)
                  _EmptyState(
                    title: 'No projects in Firestore yet',
                    subtitle:
                        'Click "Seed Default Projects" to import your existing bounty cards, or "Add Project" to create a new one.',
                  )
                else
                  for (final item in items)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: ParchmentCard(
                        borderWidth: 2,
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Wrap(
                                        spacing: 8,
                                        runSpacing: 6,
                                        children: [
                                          _Badge(
                                            label: item.category.toUpperCase(),
                                            bg: AppColors.strawHatCrimson,
                                            fg: Colors.white,
                                          ),
                                          _Badge(
                                            label: 'ORDER ${item.order}',
                                            bg: AppColors.oceanNavy,
                                            fg: AppColors.treasureGold,
                                          ),
                                          if (item.bounty.isNotEmpty)
                                            Text(
                                              item.bounty,
                                              style: AppTypography.mono(
                                                color: AppColors.ropeWood,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        item.title,
                                        style: AppTypography.heading(
                                          color: AppColors.onParchment,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        item.description,
                                        style: AppTypography.sans(
                                          color: AppColors.parchmentInk,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  tooltip: 'Edit',
                                  onPressed: () =>
                                      _openProjectForm(context, existing: item),
                                  icon: const Icon(
                                    Icons.edit_outlined,
                                    color: AppColors.oceanNavy,
                                  ),
                                ),
                                IconButton(
                                  tooltip: 'Delete',
                                  onPressed: () =>
                                      _confirmDeleteProject(context, item),
                                  icon: const Icon(
                                    Icons.delete_outline_rounded,
                                    color: AppColors.strawHatCrimson,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _seedProjects(BuildContext context) async {
    try {
      await PortfolioRepository.instance.seedDefaultProjects();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Default projects saved to Firestore!')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to seed: $e')),
        );
      }
    }
  }

  Future<void> _openProjectForm(
    BuildContext context, {
    ProjectItem? existing,
    int nextOrder = 0,
  }) async {
    await showDialog<void>(
      context: context,
      builder: (_) => _ProjectFormDialog(
        existing: existing,
        defaultOrder: nextOrder,
      ),
    );
  }

  Future<void> _confirmDeleteProject(
    BuildContext context,
    ProjectItem item,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.parchment,
        title: Text(
          'Delete Project?',
          style: AppTypography.heading(color: AppColors.onParchment),
        ),
        content: Text(
          'Remove "${item.title}" from Firestore?',
          style: AppTypography.sans(color: AppColors.parchmentInk),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.strawHatCrimson,
              foregroundColor: Colors.white,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await PortfolioRepository.instance.deleteProject(item.id);
    }
  }
}

class _ProjectFormDialog extends StatefulWidget {
  final ProjectItem? existing;
  final int defaultOrder;

  const _ProjectFormDialog({this.existing, required this.defaultOrder});

  @override
  State<_ProjectFormDialog> createState() => _ProjectFormDialogState();
}

class _ProjectFormDialogState extends State<_ProjectFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleCtrl;
  late final TextEditingController _bountyCtrl;
  late final TextEditingController _impactCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _techCtrl;
  late final TextEditingController _androidCtrl;
  late final TextEditingController _iosCtrl;
  late final TextEditingController _githubCtrl;
  late final TextEditingController _orderCtrl;
  late String _category;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final p = widget.existing;
    _titleCtrl = TextEditingController(text: p?.title ?? '');
    _bountyCtrl = TextEditingController(
      text: p?.bounty ?? 'WANTED · ฿ 200,000,000',
    );
    _impactCtrl = TextEditingController(text: p?.impact ?? '');
    _descCtrl = TextEditingController(text: p?.description ?? '');
    _techCtrl = TextEditingController(
      text: p?.technologies.join(', ') ?? '',
    );
    _androidCtrl = TextEditingController(text: p?.androidUrl ?? '');
    _iosCtrl = TextEditingController(text: p?.iosUrl ?? '');
    _githubCtrl = TextEditingController(text: p?.githubUrl ?? '');
    _orderCtrl = TextEditingController(
      text: (p?.order ?? widget.defaultOrder).toString(),
    );
    _category = p?.category ?? 'flutter';
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _bountyCtrl.dispose();
    _impactCtrl.dispose();
    _descCtrl.dispose();
    _techCtrl.dispose();
    _androidCtrl.dispose();
    _iosCtrl.dispose();
    _githubCtrl.dispose();
    _orderCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _isSaving = true);

    final techs = _techCtrl.text
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();

    String? opt(TextEditingController c) {
      final v = c.text.trim();
      return v.isEmpty ? null : v;
    }

    final item = ProjectItem(
      id: widget.existing?.id ?? '',
      category: _category,
      bounty: _bountyCtrl.text.trim(),
      title: _titleCtrl.text.trim(),
      impact: _impactCtrl.text.trim(),
      description: _descCtrl.text.trim(),
      technologies: techs,
      androidUrl: opt(_androidCtrl),
      iosUrl: opt(_iosCtrl),
      githubUrl: opt(_githubCtrl),
      order: int.tryParse(_orderCtrl.text.trim()) ?? 0,
    );

    try {
      final repo = PortfolioRepository.instance;
      if (widget.existing == null) {
        await repo.addProject(item);
      } else {
        await repo.updateProject(item);
      }
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to save: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existing != null;
    return AlertDialog(
      backgroundColor: AppColors.parchment,
      title: Text(
        isEditing ? 'Edit Project' : 'Add Project',
        style: AppTypography.heading(
          color: AppColors.onParchment,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
      content: SizedBox(
        width: 540,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _titleCtrl,
                  style: AppTypography.sans(color: AppColors.onParchment),
                  decoration: _adminInputDecoration(
                    label: 'Project Title',
                    hint: 'e.g. My Awesome App',
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue:
                            ProjectItem.categoryOptions.contains(_category)
                                ? _category
                                : 'flutter',
                        dropdownColor: AppColors.parchment,
                        style: AppTypography.sans(color: AppColors.onParchment),
                        decoration: _adminInputDecoration(
                          label: 'Category',
                          hint: 'flutter',
                        ),
                        items: ProjectItem.categoryOptions
                            .map(
                              (c) => DropdownMenuItem(
                                value: c,
                                child: Text(c.toUpperCase()),
                              ),
                            )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setState(() => _category = v);
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _orderCtrl,
                        keyboardType: TextInputType.number,
                        style: AppTypography.sans(color: AppColors.onParchment),
                        decoration: _adminInputDecoration(
                          label: 'Order (0 = first)',
                          hint: '0',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _bountyCtrl,
                        style: AppTypography.sans(color: AppColors.onParchment),
                        decoration: _adminInputDecoration(
                          label: 'Bounty Label',
                          hint: 'WANTED · ฿ 200,000,000',
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _impactCtrl,
                        style: AppTypography.sans(color: AppColors.onParchment),
                        decoration: _adminInputDecoration(
                          label: 'Impact / Badge',
                          hint: 'Live Production App',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _descCtrl,
                  maxLines: 3,
                  style: AppTypography.sans(color: AppColors.onParchment),
                  decoration: _adminInputDecoration(
                    label: 'Description',
                    hint: 'What the project does...',
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _techCtrl,
                  style: AppTypography.sans(color: AppColors.onParchment),
                  decoration: _adminInputDecoration(
                    label: 'Technologies (comma-separated)',
                    hint: 'Flutter, Dart, Firebase, REST API',
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _androidCtrl,
                  style: AppTypography.sans(color: AppColors.onParchment),
                  decoration: _adminInputDecoration(
                    label: 'Play Store URL (optional)',
                    hint: 'https://play.google.com/...',
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _iosCtrl,
                  style: AppTypography.sans(color: AppColors.onParchment),
                  decoration: _adminInputDecoration(
                    label: 'App Store URL (optional)',
                    hint: 'https://apps.apple.com/...',
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _githubCtrl,
                  style: AppTypography.sans(color: AppColors.onParchment),
                  decoration: _adminInputDecoration(
                    label: 'GitHub URL (optional)',
                    hint: 'https://github.com/...',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isSaving ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _isSaving ? null : _save,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.strawHatCrimson,
            foregroundColor: Colors.white,
          ),
          child: _isSaving
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : Text(isEditing ? 'Save Changes' : 'Create'),
        ),
      ],
    );
  }
}

// =============================================================================
// SHARED ADMIN UI HELPERS
// =============================================================================

InputDecoration _adminInputDecoration({
  required String label,
  required String hint,
  IconData? icon,
  Widget? suffix,
}) {
  return InputDecoration(
    labelText: label,
    hintText: hint,
    labelStyle: AppTypography.mono(
      color: AppColors.onParchment,
      fontSize: 12,
      fontWeight: FontWeight.w600,
    ),
    hintStyle: AppTypography.sans(
      color: AppColors.parchmentMuted.withValues(alpha: 0.7),
      fontSize: 13,
    ),
    prefixIcon:
        icon != null ? Icon(icon, color: AppColors.ropeWood, size: 18) : null,
    suffixIcon: suffix,
    filled: true,
    fillColor: AppColors.parchmentLowest,
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(4),
      borderSide: const BorderSide(color: AppColors.ropeWood, width: 1.5),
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
        width: 1.5,
      ),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(4),
      borderSide: const BorderSide(
        color: AppColors.strawHatCrimson,
        width: 2,
      ),
    ),
  );
}

class _Badge extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;

  const _Badge({required this.label, required this.bg, required this.fg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: AppTypography.mono(
          color: fg,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final String title;
  final String subtitle;

  const _EmptyState({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return ParchmentCard(
      borderWidth: 2,
      padding: const EdgeInsets.all(28),
      child: Column(
        children: [
          const Icon(
            Icons.inbox_outlined,
            size: 40,
            color: AppColors.ropeWood,
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: AppTypography.heading(
              color: AppColors.onParchment,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: AppTypography.sans(
              color: AppColors.parchmentInk,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  const _ErrorState({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          'Firestore Error:\n$message',
          textAlign: TextAlign.center,
          style: AppTypography.sans(color: AppColors.parchment),
        ),
      ),
    );
  }
}
