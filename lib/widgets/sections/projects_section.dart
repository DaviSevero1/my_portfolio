import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';

import '../../utils/constants.dart';
import '../../utils/responsive.dart';
import '../animated_phone_mockup.dart';

class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late List<AnimationController> _projectAnimationControllers;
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

    _projectAnimationControllers = List.generate(
      3, // Number of projects
      (index) => AnimationController(
        duration: AppConstants.animationDurationSlow,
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
  }

  @override
  void dispose() {
    _animationController.dispose();
    for (final controller in _projectAnimationControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _checkAnimation() {
    if (!_hasAnimated) {
      _hasAnimated = true;
      _animationController.forward();

      // Animate projects with staggered delay
      for (int i = 0; i < _projectAnimationControllers.length; i++) {
        Future.delayed(Duration(milliseconds: 300 + (i * 200)), () {
          if (mounted) {
            _projectAnimationControllers[i].forward();
          }
        });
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
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Trigger animation when widget becomes visible
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _checkAnimation();
            });

            return AnimatedBuilder(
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
                        _buildProjectsList(l10n),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(AppLocalizations l10n) {
    return Column(
      children: [
        Text(
          l10n.projectsTitle,
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onSurface,
            fontSize: Responsive.isMobile(context) ? 28 : 36,
          ),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: AppConstants.spacingM),

        Text(
          l10n.projectsSubtitle,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
          ),
          textAlign: TextAlign.center,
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
      ],
    );
  }

  Widget _buildProjectsList(AppLocalizations l10n) {
    final projects = _getProjects(l10n);

    return Column(
      children: projects.asMap().entries.map((entry) {
        final index = entry.key;
        final project = entry.value;
        final isEven = index % 2 == 0;

        return Padding(
          padding: const EdgeInsets.only(bottom: AppConstants.spacingXXXL),
          child: _buildProjectCard(project, index, isEven),
        );
      }).toList(),
    );
  }

  Widget _buildProjectCard(
    Map<String, dynamic> project,
    int index,
    bool isEven,
  ) {
    return AnimatedBuilder(
      animation: _projectAnimationControllers[index],
      builder: (context, child) {
        final animation = _projectAnimationControllers[index];

        return Transform.translate(
          offset:
              Tween<Offset>(
                    begin: Offset(isEven ? -50 : 50, 30),
                    end: Offset.zero,
                  )
                  .animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutBack,
                    ),
                  )
                  .value,
          child: Opacity(
            opacity: Tween<double>(begin: 0.0, end: 1.0)
                .animate(
                  CurvedAnimation(parent: animation, curve: Curves.easeOut),
                )
                .value,
            child: Responsive(
              mobile: _buildMobileProjectCard(project, index),
              desktop: _buildDesktopProjectCard(project, index, isEven),
            ),
          ),
        );
      },
    );
  }

  Widget _buildDesktopProjectCard(
    Map<String, dynamic> project,
    int index,
    bool isEven,
  ) {
    final mockupsWidget = _buildProjectMockups(project, index);
    final contentWidget = _buildProjectContent(
      project,
      isDesktop: true,
      alignLeft: !isEven,
    );

    return Container(
      constraints: const BoxConstraints(maxWidth: 1200),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: isEven
            ? [
                Expanded(flex: 3, child: contentWidget),
                const SizedBox(width: AppConstants.spacingXXL),
                Expanded(flex: 2, child: mockupsWidget),
              ]
            : [
                Expanded(flex: 2, child: mockupsWidget),
                const SizedBox(width: AppConstants.spacingXXL),
                Expanded(flex: 3, child: contentWidget),
              ],
      ),
    );
  }

  Widget _buildMobileProjectCard(Map<String, dynamic> project, int index) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 400),
      child: Column(
        children: [
          _buildProjectContent(project, isDesktop: false, alignLeft: false),
          const SizedBox(height: AppConstants.spacingXL),
          _buildProjectMockups(project, index),
        ],
      ),
    );
  }

  Widget _buildProjectContent(
    Map<String, dynamic> project, {
    required bool isDesktop,
    required bool alignLeft,
  }) {
    return Column(
      crossAxisAlignment: isDesktop
          ? (alignLeft ? CrossAxisAlignment.start : CrossAxisAlignment.end)
          : CrossAxisAlignment.center,
      children: [
        // Project category
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.spacingM,
            vertical: AppConstants.spacingS,
          ),
          decoration: BoxDecoration(
            color: (project['color'] as Color).withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppConstants.radiusL),
            border: Border.all(
              color: (project['color'] as Color).withOpacity(0.3),
            ),
          ),
          child: Text(
            project['category'] as String,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: project['color'] as Color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        const SizedBox(height: AppConstants.spacingM),

        // Project title
        Text(
          project['title'] as String,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onSurface,
          ),
          textAlign: isDesktop
              ? (alignLeft ? TextAlign.left : TextAlign.right)
              : TextAlign.center,
        ),

        const SizedBox(height: AppConstants.spacingM),

        // Project description
        Container(
          constraints: BoxConstraints(
            maxWidth: isDesktop ? 500 : double.infinity,
          ),
          child: Text(
            project['description'] as String,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.8),
              height: 1.6,
            ),
            textAlign: isDesktop
                ? (alignLeft ? TextAlign.left : TextAlign.right)
                : TextAlign.center,
          ),
        ),

        const SizedBox(height: AppConstants.spacingL),

        // Technologies
        Wrap(
          spacing: AppConstants.spacingS,
          runSpacing: AppConstants.spacingS,
          alignment: isDesktop
              ? (alignLeft ? WrapAlignment.start : WrapAlignment.end)
              : WrapAlignment.center,
          children: (project['technologies'] as List<String>).map((tech) {
            return Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.spacingM,
                vertical: AppConstants.spacingS,
              ),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(AppConstants.radiusS),
                border: Border.all(color: Theme.of(context).dividerColor),
              ),
              child: Text(
                tech,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withOpacity(0.8),
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: AppConstants.spacingL),

        // Features
        Column(
          crossAxisAlignment: isDesktop
              ? (alignLeft ? CrossAxisAlignment.start : CrossAxisAlignment.end)
              : CrossAxisAlignment.center,
          children: (project['features'] as List<String>).map((feature) {
            return Padding(
              padding: const EdgeInsets.only(bottom: AppConstants.spacingS),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (isDesktop && !alignLeft) ...[
                    Expanded(
                      child: Text(
                        feature,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(
                            context,
                          ).colorScheme.onSurface.withOpacity(0.7),
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ),
                    const SizedBox(width: AppConstants.spacingS),
                    Icon(
                      Icons.check_circle_outline,
                      size: 16,
                      color: project['color'] as Color,
                    ),
                  ] else ...[
                    Icon(
                      Icons.check_circle_outline,
                      size: 16,
                      color: project['color'] as Color,
                    ),
                    const SizedBox(width: AppConstants.spacingS),
                    Flexible(
                      child: Text(
                        feature,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(
                            context,
                          ).colorScheme.onSurface.withOpacity(0.7),
                        ),
                        textAlign: isDesktop
                            ? TextAlign.left
                            : TextAlign.center,
                      ),
                    ),
                  ],
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildProjectMockups(Map<String, dynamic> project, int index) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Left phone mockup
        AnimatedPhoneMockup(
          image: 'assets/mockups/placeholder_${index}_1.png',
          delay: Duration(milliseconds: 100),
          isLeftPhone: true,
        ),

        const SizedBox(width: AppConstants.spacingL),

        // Right phone mockup
        AnimatedPhoneMockup(
          image: 'assets/mockups/placeholder_${index}_2.png',
          delay: Duration(milliseconds: 300),
          isLeftPhone: false,
        ),
      ],
    );
  }

  List<Map<String, dynamic>> _getProjects(AppLocalizations l10n) {
    return [
      {
        'title': l10n.projectFintech,
        'description': l10n.projectFintechDesc,
        'category': 'Fintech',
        'color': const Color(0xFF4CAF50),
        'technologies': ['Flutter', 'BLoC', 'Firebase', 'Payment APIs'],
        'features': [
          'Real-time transactions',
          'Biometric authentication',
          'Investment tracking',
          'Multi-currency support',
        ],
      },
      {
        'title': l10n.projectEcommerce,
        'description': l10n.projectEcommerceDesc,
        'category': 'E-commerce',
        'color': const Color(0xFFFF9800),
        'technologies': ['React Native', 'Redux', 'Stripe', 'GraphQL'],
        'features': [
          'Product catalog',
          'Shopping cart',
          'Order tracking',
          'Payment integration',
        ],
      },
      {
        'title': l10n.projectHealthcare,
        'description': l10n.projectHealthcareDesc,
        'category': 'Healthcare',
        'color': const Color(0xFF2196F3),
        'technologies': ['Flutter', 'Provider', 'WebRTC', 'FHIR'],
        'features': [
          'Video consultations',
          'Medical records',
          'Prescription management',
          'Appointment scheduling',
        ],
      },
    ];
  }
}
