import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../utils/constants.dart';
import '../../utils/responsive.dart';

class SkillsSection extends StatefulWidget {
  const SkillsSection({super.key});

  @override
  State<SkillsSection> createState() => _SkillsSectionState();
}

class _SkillsSectionState extends State<SkillsSection>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late List<AnimationController> _skillAnimationControllers;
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

    _skillAnimationControllers = List.generate(
      6, // Number of skills
      (index) => AnimationController(
        duration: AppConstants.animationDurationMedium,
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
    for (final controller in _skillAnimationControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _checkAnimation() {
    if (!_hasAnimated) {
      _hasAnimated = true;
      _animationController.forward();

      // Animate skills with staggered delay
      for (int i = 0; i < _skillAnimationControllers.length; i++) {
        Future.delayed(Duration(milliseconds: 200 + (i * 100)), () {
          if (mounted) {
            _skillAnimationControllers[i].forward();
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
      color: Theme.of(context).colorScheme.surface,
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
                        _buildSkillsGrid(l10n),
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
          l10n.skillsTitle,
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onSurface,
            fontSize: Responsive.isMobile(context) ? 28 : 36,
          ),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: AppConstants.spacingM),

        Text(
          l10n.skillsSubtitle,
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

  Widget _buildSkillsGrid(AppLocalizations l10n) {
    final skills = _getSkills(l10n);

    return Responsive(
      mobile: _buildMobileGrid(skills),
      tablet: _buildTabletGrid(skills),
      desktop: _buildDesktopGrid(skills),
    );
  }

  Widget _buildDesktopGrid(List<Map<String, dynamic>> skills) {
    return Wrap(
      spacing: AppConstants.spacingL,
      runSpacing: AppConstants.spacingL,
      alignment: WrapAlignment.center,
      children: skills.asMap().entries.map((entry) {
        final index = entry.key;
        final skill = entry.value;
        return SizedBox(width: 350, child: _buildSkillCard(skill, index));
      }).toList(),
    );
  }

  Widget _buildTabletGrid(List<Map<String, dynamic>> skills) {
    return Wrap(
      spacing: AppConstants.spacingL,
      runSpacing: AppConstants.spacingL,
      alignment: WrapAlignment.center,
      children: skills.asMap().entries.map((entry) {
        final index = entry.key;
        final skill = entry.value;
        return SizedBox(width: 300, child: _buildSkillCard(skill, index));
      }).toList(),
    );
  }

  Widget _buildMobileGrid(List<Map<String, dynamic>> skills) {
    return Column(
      children: skills.asMap().entries.map((entry) {
        final index = entry.key;
        final skill = entry.value;
        return Padding(
          padding: const EdgeInsets.only(bottom: AppConstants.spacingL),
          child: _buildSkillCard(skill, index),
        );
      }).toList(),
    );
  }

  Widget _buildSkillCard(Map<String, dynamic> skill, int index) {
    return AnimatedBuilder(
      animation: _skillAnimationControllers[index],
      builder: (context, child) {
        final animation = _skillAnimationControllers[index];

        return Transform.scale(
          scale: Tween<double>(begin: 0.8, end: 1.0)
              .animate(
                CurvedAnimation(parent: animation, curve: Curves.elasticOut),
              )
              .value,
          child: Opacity(
            opacity: Tween<double>(begin: 0.0, end: 1.0)
                .animate(
                  CurvedAnimation(parent: animation, curve: Curves.easeOut),
                )
                .value,
            child: Container(
              padding: const EdgeInsets.all(AppConstants.spacingXL),
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                borderRadius: BorderRadius.circular(AppConstants.radiusL),
                border: Border.all(color: Theme.of(context).dividerColor),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(AppConstants.spacingM),
                        decoration: BoxDecoration(
                          gradient: skill['gradient'] as LinearGradient,
                          borderRadius: BorderRadius.circular(
                            AppConstants.radiusM,
                          ),
                        ),
                        child: Icon(
                          skill['icon'] as IconData,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: AppConstants.spacingM),
                      Expanded(
                        child: Text(
                          skill['title'] as String,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppConstants.spacingM),

                  Text(
                    skill['description'] as String,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withOpacity(0.7),
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: AppConstants.spacingL),

                  // Technologies
                  Wrap(
                    spacing: AppConstants.spacingS,
                    runSpacing: AppConstants.spacingS,
                    children: (skill['technologies'] as List<String>).map((
                      tech,
                    ) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppConstants.spacingM,
                          vertical: AppConstants.spacingS,
                        ),
                        decoration: BoxDecoration(
                          color: Theme.of(
                            context,
                          ).colorScheme.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(
                            AppConstants.radiusS,
                          ),
                          border: Border.all(
                            color: Theme.of(
                              context,
                            ).colorScheme.primary.withOpacity(0.2),
                          ),
                        ),
                        child: Text(
                          tech,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.primary,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  List<Map<String, dynamic>> _getSkills(AppLocalizations l10n) {
    return [
      {
        'title': l10n.skillFlutter,
        'description': l10n.skillFlutterDesc,
        'icon': Icons.phone_android,
        'gradient': const LinearGradient(
          colors: [Color(0xFF02569B), Color(0xFF0277BD)],
        ),
        'technologies': ['Flutter', 'Dart', 'Widgets', 'Hot Reload'],
      },
      {
        'title': l10n.skillReactNative,
        'description': l10n.skillReactNativeDesc,
        'icon': FontAwesomeIcons.react,
        'gradient': const LinearGradient(
          colors: [Color(0xFF61DAFB), Color(0xFF21759B)],
        ),
        'technologies': ['React Native', 'JavaScript', 'TypeScript', 'Metro'],
      },
      {
        'title': l10n.skillBackend,
        'description': l10n.skillBackendDesc,
        'icon': Icons.cloud_outlined,
        'gradient': const LinearGradient(
          colors: [Color(0xFF4CAF50), Color(0xFF2E7D32)],
        ),
        'technologies': ['REST APIs', 'GraphQL', 'Firebase', 'AWS'],
      },
      {
        'title': l10n.skillTesting,
        'description': l10n.skillTestingDesc,
        'icon': Icons.bug_report_outlined,
        'gradient': const LinearGradient(
          colors: [Color(0xFFFF9800), Color(0xFFE65100)],
        ),
        'technologies': ['Patrol', 'Unit Tests', 'Widget Tests', 'Integration'],
      },
      {
        'title': l10n.skillStateManagement,
        'description': l10n.skillStateManagementDesc,
        'icon': Icons.settings_outlined,
        'gradient': const LinearGradient(
          colors: [Color(0xFF9C27B0), Color(0xFF4A148C)],
        ),
        'technologies': ['BLoC', 'Provider', 'GetX', 'Redux'],
      },
      {
        'title': l10n.skillCI,
        'description': l10n.skillCIDesc,
        'icon': Icons.sync_outlined,
        'gradient': const LinearGradient(
          colors: [Color(0xFFF44336), Color(0xFFB71C1C)],
        ),
        'technologies': ['Jenkins', 'GitHub Actions', 'Fastlane', 'Docker'],
      },
    ];
  }
}
