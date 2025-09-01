import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../l10n/app_localizations.dart';

import '../../blocs/language/language_bloc.dart';

import '../../utils/constants.dart';
import '../../utils/responsive.dart';

class AppBarWidget extends StatefulWidget {
  const AppBarWidget({
    super.key,
    required this.onNavigateToSection,
    required this.onToggleTheme,
    required this.onToggleLanguage,
    required this.heroKey,
    required this.aboutKey,
    required this.skillsKey,
    required this.projectsKey,
    required this.contactKey,
  });

  final Function(GlobalKey) onNavigateToSection;
  final VoidCallback onToggleTheme;
  final VoidCallback onToggleLanguage;
  final GlobalKey heroKey;
  final GlobalKey aboutKey;
  final GlobalKey skillsKey;
  final GlobalKey projectsKey;
  final GlobalKey contactKey;

  @override
  State<AppBarWidget> createState() => _AppBarWidgetState();
}

class _AppBarWidgetState extends State<AppBarWidget> {
  bool _isScrolled = false;

  @override
  void initState() {
    super.initState();
    // Listen to scroll to change app bar appearance
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        final scrollController = PrimaryScrollController.of(context);
        if (scrollController != null) {
          scrollController.addListener(_onScroll);
        }
      }
    });
  }

  void _onScroll() {
    final scrollController = PrimaryScrollController.of(context);
    if (scrollController != null) {
      final isScrolled = scrollController.offset > 100;
      if (isScrolled != _isScrolled) {
        setState(() {
          _isScrolled = isScrolled;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final currentLanguage = context
        .watch<LanguageBloc>()
        .state
        .locale
        .languageCode;

    return AnimatedContainer(
      duration: AppConstants.animationDurationMedium,
      decoration: BoxDecoration(
        color: _isScrolled
            ? Theme.of(context).scaffoldBackgroundColor.withOpacity(0.95)
            : Colors.transparent,
        boxShadow: _isScrolled
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.spacingL,
            vertical: AppConstants.spacingM,
          ),
          child: Responsive(
            mobile: _buildMobileAppBar(l10n, currentLanguage),
            desktop: _buildDesktopAppBar(l10n, currentLanguage),
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopAppBar(AppLocalizations l10n, String currentLanguage) {
    return Row(
      children: [
        // Logo/Name
        Text(
          'Davi Severo',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),

        const Spacer(),

        // Navigation Menu
        Row(
          children: [
            _buildNavItem(l10n.navigationHome, widget.heroKey),
            const SizedBox(width: AppConstants.spacingL),
            _buildNavItem(l10n.navigationAbout, widget.aboutKey),
            const SizedBox(width: AppConstants.spacingL),
            _buildNavItem(l10n.navigationSkills, widget.skillsKey),
            const SizedBox(width: AppConstants.spacingL),
            _buildNavItem(l10n.navigationProjects, widget.projectsKey),
            const SizedBox(width: AppConstants.spacingL),
            _buildNavItem(l10n.navigationContact, widget.contactKey),
          ],
        ),

        const SizedBox(width: AppConstants.spacingXL),

        // Theme and Language toggles
        Row(
          children: [
            _buildIconButton(
              icon: Icons.brightness_6,
              tooltip: l10n.toggleTheme,
              onPressed: widget.onToggleTheme,
            ),
            const SizedBox(width: AppConstants.spacingM),
            _buildIconButton(
              icon: Icons.language,
              tooltip: l10n.toggleLanguage,
              onPressed: widget.onToggleLanguage,
              label: currentLanguage.toUpperCase(),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMobileAppBar(AppLocalizations l10n, String currentLanguage) {
    return Row(
      children: [
        // Logo/Name
        Text(
          'Davi Severo',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),

        const Spacer(),

        // Theme toggle
        _buildIconButton(
          icon: Icons.brightness_6,
          tooltip: l10n.toggleTheme,
          onPressed: widget.onToggleTheme,
        ),

        const SizedBox(width: AppConstants.spacingS),

        // Language toggle
        _buildIconButton(
          icon: Icons.language,
          tooltip: l10n.toggleLanguage,
          onPressed: widget.onToggleLanguage,
          label: currentLanguage.toUpperCase(),
        ),

        const SizedBox(width: AppConstants.spacingS),

        // Mobile menu
        _buildMobileMenu(l10n),
      ],
    );
  }

  Widget _buildNavItem(String text, GlobalKey key) {
    return InkWell(
      onTap: () => widget.onNavigateToSection(key),
      borderRadius: BorderRadius.circular(AppConstants.radiusS),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.spacingM,
          vertical: AppConstants.spacingS,
        ),
        child: Text(
          text,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
    );
  }

  Widget _buildIconButton({
    required IconData icon,
    required String tooltip,
    required VoidCallback onPressed,
    String? label,
  }) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppConstants.radiusM),
        child: Container(
          padding: const EdgeInsets.all(AppConstants.spacingS),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppConstants.radiusM),
            border: Border.all(color: Theme.of(context).dividerColor),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 18,
                color: Theme.of(context).colorScheme.onSurface,
              ),
              if (label != null) ...[
                const SizedBox(width: AppConstants.spacingXS),
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMobileMenu(AppLocalizations l10n) {
    return PopupMenuButton<String>(
      icon: Icon(Icons.menu, color: Theme.of(context).colorScheme.onSurface),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.radiusM),
      ),
      itemBuilder: (context) => [
        _buildMenuItem(l10n.navigationHome, 'home'),
        _buildMenuItem(l10n.navigationAbout, 'about'),
        _buildMenuItem(l10n.navigationSkills, 'skills'),
        _buildMenuItem(l10n.navigationProjects, 'projects'),
        _buildMenuItem(l10n.navigationContact, 'contact'),
      ],
      onSelected: (value) {
        switch (value) {
          case 'home':
            widget.onNavigateToSection(widget.heroKey);
            break;
          case 'about':
            widget.onNavigateToSection(widget.aboutKey);
            break;
          case 'skills':
            widget.onNavigateToSection(widget.skillsKey);
            break;
          case 'projects':
            widget.onNavigateToSection(widget.projectsKey);
            break;
          case 'contact':
            widget.onNavigateToSection(widget.contactKey);
            break;
        }
      },
    );
  }

  PopupMenuItem<String> _buildMenuItem(String text, String value) {
    return PopupMenuItem<String>(value: value, child: Text(text));
  }
}
