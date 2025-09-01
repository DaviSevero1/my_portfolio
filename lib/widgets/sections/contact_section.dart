import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../utils/constants.dart';
import '../../utils/responsive.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late List<AnimationController> _cardAnimationControllers;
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

    // Create animation controllers for each card (3 contact options)
    _cardAnimationControllers = List.generate(
      3,
      (index) => AnimationController(
        duration: const Duration(
          milliseconds: 1500,
        ), // Longer duration for more visible effect
        vsync: this,
      ),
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
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) {
          _animationController.forward();

          // Animate cards sequentially with longer delays for testing
          for (int i = 0; i < _cardAnimationControllers.length; i++) {
            Future.delayed(Duration(milliseconds: 1000 + (i * 800)), () {
              if (mounted) {
                _cardAnimationControllers[i].forward();
              }
            });
          }
        }
      });
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    for (final controller in _cardAnimationControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _checkIfVisible() {
    if (mounted) {
      final RenderBox? renderBox = context.findRenderObject() as RenderBox?;
      if (renderBox != null && renderBox.hasSize) {
        final position = renderBox.localToGlobal(Offset.zero);
        final size = MediaQuery.of(context).size;

        // Check if widget is visible in viewport (considering partial visibility)
        final isVisible =
            position.dy < size.height * 0.8 &&
            position.dy + renderBox.size.height > size.height * 0.2;

        if (isVisible && !_hasAnimated) {
          _hasAnimated = true;
          _animationController.forward();

          // Animate cards sequentially with delays
          for (int i = 0; i < _cardAnimationControllers.length; i++) {
            Future.delayed(Duration(milliseconds: 300 + (i * 200)), () {
              if (mounted) {
                _cardAnimationControllers[i].forward();
              }
            });
          }
        } else if (!isVisible && _hasAnimated) {
          // Reset animations when section goes out of view
          _hasAnimated = false;
          _animationController.reset();
          for (final controller in _cardAnimationControllers) {
            controller.reset();
          }
        }
      }
    }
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

    return NotificationListener<ScrollNotification>(
      onNotification: (scrollNotification) {
        if (scrollNotification is ScrollUpdateNotification) {
          _checkIfVisible();
        }
        return false;
      },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: Theme.of(context).brightness == Brightness.dark
              ? AppConstants.darkGradient
              : AppConstants.primaryGradient,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Responsive.isMobile(context)
                ? AppConstants.spacingL
                : AppConstants.spacingXXL,
            vertical: AppConstants.spacingXXXL,
          ),
          child: AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Column(
                    children: [
                      _buildHeader(l10n),
                      const SizedBox(height: AppConstants.spacingXXL),
                      _buildContactOptions(l10n),
                      const SizedBox(height: AppConstants.spacingXXL),
                      _buildFooter(),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(AppLocalizations l10n) {
    return Column(
      children: [
        Text(
          l10n.contactTitle,
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: Responsive.isMobile(context) ? 28 : 36,
          ),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: AppConstants.spacingM),

        Text(
          l10n.contactSubtitle,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: Colors.white.withOpacity(0.8),
          ),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: AppConstants.spacingL),

        // Decorative line
        Container(
          width: 60,
          height: 4,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.8),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }

  Widget _buildContactOptions(AppLocalizations l10n) {
    final contactOptions = [
      {
        'title': l10n.contactEmail,
        'subtitle': AppStrings.email,
        'icon': FontAwesomeIcons.envelope,
        'url': 'mailto:${AppStrings.email}',
        'color': const Color(0xFFEA4335),
      },
      {
        'title': l10n.contactLinkedIn,
        'subtitle': 'davi-severo-santana',
        'icon': FontAwesomeIcons.linkedin,
        'url': AppStrings.linkedInUrl,
        'color': const Color(0xFF0077B5),
      },
      {
        'title': l10n.contactGitHub,
        'subtitle': 'davisevero',
        'icon': FontAwesomeIcons.github,
        'url': AppStrings.githubUrl,
        'color': const Color(0xFF333333),
      },
    ];

    return Responsive(
      mobile: _buildMobileContactOptions(contactOptions),
      desktop: _buildDesktopContactOptions(contactOptions),
    );
  }

  Widget _buildDesktopContactOptions(List<Map<String, dynamic>> options) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: options.asMap().entries.map((entry) {
        final index = entry.key;
        final option = entry.value;
        return Padding(
          padding: EdgeInsets.only(left: index > 0 ? AppConstants.spacingL : 0),
          child: _buildAnimatedContactCard(option, index),
        );
      }).toList(),
    );
  }

  Widget _buildMobileContactOptions(List<Map<String, dynamic>> options) {
    return Column(
      children: options.asMap().entries.map((entry) {
        final index = entry.key;
        final option = entry.value;
        return Padding(
          padding: EdgeInsets.only(top: index > 0 ? AppConstants.spacingL : 0),
          child: _buildAnimatedContactCard(option, index),
        );
      }).toList(),
    );
  }

  Widget _buildAnimatedContactCard(Map<String, dynamic> option, int index) {
    return AnimatedBuilder(
      animation: _cardAnimationControllers[index],
      builder: (context, child) {
        final animation = _cardAnimationControllers[index];

        // Create dramatic balloon-like animations
        final scaleAnimation = Tween<double>(
          begin: 0.0,
          end: 1.0,
        ).animate(CurvedAnimation(parent: animation, curve: Curves.elasticOut));

        final fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(
            parent: animation,
            curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
          ),
        );

        final slideAnimation =
            Tween<Offset>(
              begin: const Offset(0, 1.0), // Start further down
              end: Offset.zero,
            ).animate(
              CurvedAnimation(
                parent: animation,
                curve: const Interval(0.0, 0.8, curve: Curves.bounceOut),
              ),
            );

        return FadeTransition(
          opacity: fadeAnimation,
          child: SlideTransition(
            position: slideAnimation,
            child: Transform.scale(
              scale: scaleAnimation.value,
              child: _buildContactCard(option),
            ),
          ),
        );
      },
    );
  }

  Widget _buildContactCard(Map<String, dynamic> option) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _launchUrl(option['url'] as String),
        child: Container(
          width: Responsive.isMobile(context) ? double.infinity : 250,
          padding: const EdgeInsets.all(AppConstants.spacingXL),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppConstants.radiusL),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(AppConstants.spacingM),
                decoration: BoxDecoration(
                  color: option['color'] as Color,
                  borderRadius: BorderRadius.circular(AppConstants.radiusM),
                ),
                child: FaIcon(
                  option['icon'] as IconData,
                  color: Colors.white,
                  size: 24,
                ),
              ),

              const SizedBox(height: AppConstants.spacingM),

              Text(
                option['title'] as String,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: AppConstants.spacingS),

              Text(
                option['subtitle'] as String,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white.withOpacity(0.8),
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: AppConstants.spacingM),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.spacingM,
                  vertical: AppConstants.spacingS,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppConstants.radiusS),
                  border: Border.all(color: Colors.white.withOpacity(0.2)),
                ),
                child: Text(
                  'Get in touch',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Column(
      children: [
        Divider(color: Colors.white.withOpacity(0.2), thickness: 1),

        const SizedBox(height: AppConstants.spacingL),

        Text(
          '© 2024 Davi Severo Santana. Built with Flutter.',
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: Colors.white.withOpacity(0.6)),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: AppConstants.spacingS),

        Text(
          'Mobile Software Engineer • Flutter Specialist',
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: Colors.white.withOpacity(0.6)),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
