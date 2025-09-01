import 'package:flutter/material.dart';
import '../utils/constants.dart';

class AnimatedPhoneMockup extends StatefulWidget {
  const AnimatedPhoneMockup({
    super.key,
    required this.image,
    this.delay = Duration.zero,
    this.animationDuration = AppConstants.animationDurationSlow,
    this.isLeftPhone = false,
  });

  final String image;
  final Duration delay;
  final Duration animationDuration;
  final bool isLeftPhone;

  @override
  State<AnimatedPhoneMockup> createState() => _AnimatedPhoneMockupState();
}

class _AnimatedPhoneMockupState extends State<AnimatedPhoneMockup>
    with TickerProviderStateMixin {
  late AnimationController _mainAnimationController;
  late AnimationController _floatingAnimationController;
  late AnimationController _rotationAnimationController;
  late AnimationController _hoverAnimationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _floatingAnimation;
  late Animation<double> _rotationAnimation;
  late Animation<double> _hoverScaleAnimation;

  @override
  void initState() {
    super.initState();

    // Main animation for initial appearance
    _mainAnimationController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );

    // Continuous floating animation
    _floatingAnimationController = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    );

    // Subtle rotation animation
    _rotationAnimationController = AnimationController(
      duration: const Duration(milliseconds: 4000),
      vsync: this,
    );

    // Hover animation
    _hoverAnimationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _mainAnimationController,
        curve: Curves.easeInOut,
      ),
    );

    final slideDirection = widget.isLeftPhone ? -0.5 : 0.5;
    _slideAnimation =
        Tween<Offset>(
          begin: Offset(slideDirection, 0.8),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(
            parent: _mainAnimationController,
            curve: Curves.easeOutBack,
          ),
        );

    _scaleAnimation = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(
        parent: _mainAnimationController,
        curve: Curves.elasticOut,
      ),
    );

    // Floating animation (up and down movement)
    _floatingAnimation = Tween<double>(begin: -10.0, end: 10.0).animate(
      CurvedAnimation(
        parent: _floatingAnimationController,
        curve: Curves.easeInOut,
      ),
    );

    // Subtle rotation animation
    final rotationDirection = widget.isLeftPhone ? -0.02 : 0.02;
    _rotationAnimation =
        Tween<double>(
          begin: -rotationDirection,
          end: rotationDirection,
        ).animate(
          CurvedAnimation(
            parent: _rotationAnimationController,
            curve: Curves.easeInOut,
          ),
        );

    // Hover scale animation
    _hoverScaleAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(
        parent: _hoverAnimationController,
        curve: Curves.easeInOut,
      ),
    );

    // Start main animation after delay
    Future.delayed(widget.delay, () {
      if (mounted) {
        _mainAnimationController.forward();
        // Start continuous animations after main animation completes
        Future.delayed(widget.animationDuration, () {
          if (mounted) {
            _floatingAnimationController.repeat(reverse: true);
            _rotationAnimationController.repeat(reverse: true);
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _mainAnimationController.dispose();
    _floatingAnimationController.dispose();
    _rotationAnimationController.dispose();
    _hoverAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([
        _mainAnimationController,
        _floatingAnimationController,
        _rotationAnimationController,
        _hoverAnimationController,
      ]),
      builder: (context, child) {
        return FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: Transform.translate(
              offset: Offset(0, _floatingAnimation.value),
              child: Transform.rotate(
                angle: _rotationAnimation.value,
                child: MouseRegion(
                  onEnter: (_) => _hoverAnimationController.forward(),
                  onExit: (_) => _hoverAnimationController.reverse(),
                  child: Transform.scale(
                    scale: _hoverScaleAnimation.value,
                    child: ScaleTransition(
                      scale: _scaleAnimation,
                      child: Container(
                        width: 200,
                        height: 400,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            AppConstants.radiusXL,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(
                            AppConstants.radiusXL,
                          ),
                          child: Stack(
                            children: [
                              // Phone frame
                              Container(
                                decoration: BoxDecoration(
                                  color: Theme.of(context).colorScheme.surface,
                                  border: Border.all(
                                    color: Theme.of(context).dividerColor,
                                    width: 2,
                                  ),
                                  borderRadius: BorderRadius.circular(
                                    AppConstants.radiusXL,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    // Status bar area
                                    Container(
                                      height: 30,
                                      decoration: BoxDecoration(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSurface
                                            .withOpacity(0.1),
                                        borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(
                                            AppConstants.radiusXL - 2,
                                          ),
                                          topRight: Radius.circular(
                                            AppConstants.radiusXL - 2,
                                          ),
                                        ),
                                      ),
                                      child: Center(
                                        child: Container(
                                          width: 40,
                                          height: 4,
                                          decoration: BoxDecoration(
                                            color: Theme.of(context)
                                                .colorScheme
                                                .onSurface
                                                .withOpacity(0.3),
                                            borderRadius: BorderRadius.circular(
                                              2,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    // Screen content
                                    Expanded(
                                      child: Container(
                                        margin: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            AppConstants.radiusM,
                                          ),
                                          color: Theme.of(context)
                                              .colorScheme
                                              .primary
                                              .withOpacity(0.1),
                                        ),
                                        child: Center(
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Icon(
                                                Icons.phone_android,
                                                size: 40,
                                                color: Theme.of(
                                                  context,
                                                ).colorScheme.primary,
                                              ),
                                              const SizedBox(height: 8),
                                              Text(
                                                'App Screen',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodySmall
                                                    ?.copyWith(
                                                      color: Theme.of(
                                                        context,
                                                      ).colorScheme.primary,
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    // Bottom area
                                    Container(
                                      height: 30,
                                      decoration: BoxDecoration(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSurface
                                            .withOpacity(0.1),
                                        borderRadius: const BorderRadius.only(
                                          bottomLeft: Radius.circular(
                                            AppConstants.radiusXL - 2,
                                          ),
                                          bottomRight: Radius.circular(
                                            AppConstants.radiusXL - 2,
                                          ),
                                        ),
                                      ),
                                      child: Center(
                                        child: Container(
                                          width: 30,
                                          height: 4,
                                          decoration: BoxDecoration(
                                            color: Theme.of(context)
                                                .colorScheme
                                                .onSurface
                                                .withOpacity(0.3),
                                            borderRadius: BorderRadius.circular(
                                              2,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class PhoneMockupPlaceholder extends StatelessWidget {
  const PhoneMockupPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 400,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border.all(color: Theme.of(context).dividerColor, width: 2),
        borderRadius: BorderRadius.circular(AppConstants.radiusXL),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          // Status bar area
          Container(
            height: 30,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppConstants.radiusXL - 2),
                topRight: Radius.circular(AppConstants.radiusXL - 2),
              ),
            ),
            child: Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
          // Screen content
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppConstants.radiusM),
              ),
              child: Center(
                child: Icon(
                  Icons.phone_android,
                  size: 50,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          ),
          // Bottom area
          Container(
            height: 30,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.1),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(AppConstants.radiusXL - 2),
                bottomRight: Radius.circular(AppConstants.radiusXL - 2),
              ),
            ),
            child: Center(
              child: Container(
                width: 30,
                height: 4,
                decoration: BoxDecoration(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
