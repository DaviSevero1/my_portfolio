import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';

import '../../utils/constants.dart';
import '../../utils/responsive.dart';

class AboutSection extends StatefulWidget {
  const AboutSection({super.key});

  @override
  State<AboutSection> createState() => _AboutSectionState();
}

class _AboutSectionState extends State<AboutSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  bool _hasAnimated = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: AppConstants.animationDurationSlow,
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeOutBack,
          ),
        );

    // Start animations automatically for testing
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _animationController.forward();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _checkIfVisible() {
    if (mounted) {
      final RenderBox? renderBox = context.findRenderObject() as RenderBox?;
      if (renderBox != null && renderBox.hasSize) {
        final position = renderBox.localToGlobal(Offset.zero);
        final size = MediaQuery.of(context).size;

        // Check if widget is visible in viewport
        final isVisible =
            position.dy < size.height * 0.8 &&
            position.dy + renderBox.size.height > size.height * 0.2;

        if (isVisible && !_hasAnimated) {
          _hasAnimated = true;
          _animationController.forward();
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      width: double.infinity,
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: Responsive.isMobile(context)
              ? AppConstants.spacingL
              : AppConstants.spacingXXL,
          vertical: AppConstants.spacingXXXL,
        ),
        child: NotificationListener<ScrollNotification>(
          onNotification: (scrollNotification) {
            if (scrollNotification is ScrollUpdateNotification) {
              _checkIfVisible();
            }
            return false;
          },
          child: AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Responsive(
                    mobile: _buildMobileLayout(l10n),
                    desktop: _buildDesktopLayout(l10n),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopLayout(AppLocalizations l10n) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left side - Image/Illustration
        Expanded(flex: 2, child: _buildIllustration()),

        const SizedBox(width: AppConstants.spacingXXL),

        // Right side - Content
        Expanded(flex: 3, child: _buildContent(l10n, isDesktop: true)),
      ],
    );
  }

  Widget _buildMobileLayout(AppLocalizations l10n) {
    return Column(
      children: [
        _buildContent(l10n, isDesktop: false),
        const SizedBox(height: AppConstants.spacingXL),
        _buildIllustration(),
      ],
    );
  }

  Widget _buildContent(AppLocalizations l10n, {required bool isDesktop}) {
    return Column(
      crossAxisAlignment: isDesktop
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        // Section title
        Text(
          l10n.aboutTitle,
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onSurface,
            fontSize: isDesktop ? 36 : 28,
          ),
          textAlign: isDesktop ? TextAlign.left : TextAlign.center,
        ),

        const SizedBox(height: AppConstants.spacingL),

        // Decorative line
        Container(
          width: 60,
          height: 4,
          decoration: BoxDecoration(
            gradient: AppConstants.primaryGradient,
            borderRadius: BorderRadius.circular(2),
          ),
        ),

        const SizedBox(height: AppConstants.spacingXL),

        // Description
        Container(
          constraints: BoxConstraints(
            maxWidth: isDesktop ? 600 : double.infinity,
          ),
          child: Text(
            l10n.aboutDescription,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              height: 1.8,
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.8),
              fontSize: 16,
            ),
            textAlign: isDesktop ? TextAlign.left : TextAlign.center,
          ),
        ),

        const SizedBox(height: AppConstants.spacingXL),

        // Stats/Highlights
        _buildHighlights(l10n, isDesktop),
      ],
    );
  }

  Widget _buildHighlights(AppLocalizations l10n, bool isDesktop) {
    final highlights = [
      {
        'title': '5+',
        'subtitle': 'Years Experience',
        'icon': Icons.work_outline,
      },
      {
        'title': '50+',
        'subtitle': 'Projects Completed',
        'icon': Icons.code_outlined,
      },
      {
        'title': '1M+',
        'subtitle': 'Users Impacted',
        'icon': Icons.people_outline,
      },
    ];

    return Wrap(
      spacing: AppConstants.spacingL,
      runSpacing: AppConstants.spacingL,
      alignment: isDesktop ? WrapAlignment.start : WrapAlignment.center,
      children: highlights.map((highlight) {
        return Container(
          width: 150,
          padding: const EdgeInsets.all(AppConstants.spacingL),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(AppConstants.radiusL),
            border: Border.all(color: Theme.of(context).dividerColor),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              Icon(
                highlight['icon'] as IconData,
                size: 32,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: AppConstants.spacingS),
              Text(
                highlight['title'] as String,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: AppConstants.spacingXS),
              Text(
                highlight['subtitle'] as String,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withOpacity(0.6),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildIllustration() {
    return Center(
      child: Container(
        width: 400,
        height: 300,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Theme.of(context).colorScheme.primary.withOpacity(0.1),
              Theme.of(context).colorScheme.secondary.withOpacity(0.1),
            ],
          ),
          borderRadius: BorderRadius.circular(AppConstants.radiusXL),
          border: Border.all(color: Theme.of(context).dividerColor),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.phone_android,
                size: 80,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: AppConstants.spacingM),
              Text(
                'Mobile Development',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withOpacity(0.7),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
