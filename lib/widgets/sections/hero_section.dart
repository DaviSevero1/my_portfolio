import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../utils/constants.dart';
import '../../utils/responsive.dart';

class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: const Interval(0.2, 0.8, curve: Curves.easeOutBack),
          ),
        );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      height: Responsive.isMobile(context)
          ? null // Remove fixed height for mobile to allow content to define height
          : AppConstants.heroSectionHeight,
      constraints: Responsive.isMobile(context)
          ? BoxConstraints(minHeight: MediaQuery.of(context).size.height * 0.8)
          : null,
      decoration: BoxDecoration(
        gradient: Theme.of(context).brightness == Brightness.dark
            ? AppConstants.darkGradient
            : AppConstants.primaryGradient,
      ),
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
    );
  }

  Widget _buildDesktopLayout(AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacingXXL),
      child: Row(
        children: [
          // Left side - Content
          Expanded(
            flex: 3,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildContent(l10n, isDesktop: true),
                const SizedBox(height: AppConstants.spacingXL),
                _buildSocialLinks(),
              ],
            ),
          ),

          const SizedBox(width: AppConstants.spacingXXL),

          // Right side - Avatar/Illustration
          Expanded(flex: 2, child: _buildProfileSection()),
        ],
      ),
    );
  }

  Widget _buildMobileLayout(AppLocalizations l10n) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConstants.spacingL),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: AppConstants.spacingL), // Add top spacing
          _buildProfileSection(),
          const SizedBox(height: AppConstants.spacingL), // Reduced spacing
          _buildContent(l10n, isDesktop: false),
          const SizedBox(height: AppConstants.spacingL), // Reduced spacing
          _buildSocialLinks(),
          const SizedBox(height: AppConstants.spacingL), // Add bottom spacing
        ],
      ),
    );
  }

  Widget _buildContent(AppLocalizations l10n, {required bool isDesktop}) {
    return Column(
      crossAxisAlignment: isDesktop
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        // Greeting
        Text(
          'Hello, I\'m',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: Colors.white.withOpacity(0.9),
            fontWeight: FontWeight.w400,
          ),
          textAlign: isDesktop ? TextAlign.left : TextAlign.center,
        ),

        const SizedBox(height: AppConstants.spacingS),

        // Name
        Text(
          'Davi Severo Santana',
          style: Theme.of(context).textTheme.displayMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: isDesktop ? 48 : 36,
          ),
          textAlign: isDesktop ? TextAlign.left : TextAlign.center,
        ),

        const SizedBox(height: AppConstants.spacingM),

        // Title
        Text(
          l10n.heroTitle,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: AppConstants.secondaryTeal,
            fontWeight: FontWeight.w600,
            fontSize: isDesktop ? 28 : 22,
          ),
          textAlign: isDesktop ? TextAlign.left : TextAlign.center,
        ),

        const SizedBox(height: AppConstants.spacingS),

        // Subtitle
        Text(
          l10n.heroSubtitle,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: Colors.white.withOpacity(0.8),
            fontWeight: FontWeight.w400,
          ),
          textAlign: isDesktop ? TextAlign.left : TextAlign.center,
        ),

        const SizedBox(height: AppConstants.spacingL),

        // Current role
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.spacingM,
            vertical: AppConstants.spacingS,
          ),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppConstants.radiusL),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: Text(
            l10n.heroCurrentRole,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),

        const SizedBox(height: AppConstants.spacingXL),

        // Description
        Container(
          constraints: BoxConstraints(
            maxWidth: isDesktop ? 600 : double.infinity,
          ),
          child: Text(
            l10n.heroDescription,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Colors.white.withOpacity(0.9),
              height: 1.6,
            ),
            textAlign: isDesktop ? TextAlign.left : TextAlign.center,
          ),
        ),
      ],
    );
  }

  Widget _buildProfileSection() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = Responsive.isMobile(context);
        final size = isMobile ? 200.0 : 300.0;
        final iconSize = isMobile ? 80.0 : 120.0;

        return Center(
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.2),
                  Colors.white.withOpacity(0.1),
                ],
              ),
              border: Border.all(
                color: Colors.white.withOpacity(0.3),
                width: 2,
              ),
            ),
            child: Center(
              child: Icon(
                Icons.person,
                size: iconSize,
                color: Colors.white.withOpacity(0.8),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSocialLinks() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildSocialButton(
          icon: FontAwesomeIcons.linkedin,
          url: AppStrings.linkedInUrl,
          label: 'LinkedIn',
        ),
        const SizedBox(width: AppConstants.spacingM),
        _buildSocialButton(
          icon: FontAwesomeIcons.github,
          url: AppStrings.githubUrl,
          label: 'GitHub',
        ),
        const SizedBox(width: AppConstants.spacingM),
        _buildSocialButton(
          icon: FontAwesomeIcons.envelope,
          url: 'mailto:${AppStrings.email}',
          label: 'Email',
        ),
      ],
    );
  }

  Widget _buildSocialButton({
    required IconData icon,
    required String url,
    required String label,
  }) {
    return Tooltip(
      message: label,
      child: InkWell(
        onTap: () => _launchUrl(url),
        borderRadius: BorderRadius.circular(AppConstants.radiusM),
        child: Container(
          padding: const EdgeInsets.all(AppConstants.spacingM),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppConstants.radiusM),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: FaIcon(icon, color: Colors.white, size: 20),
        ),
      ),
    );
  }
}
