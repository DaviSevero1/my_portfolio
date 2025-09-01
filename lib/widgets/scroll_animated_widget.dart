import 'package:flutter/material.dart';

class ScrollAnimatedWidget extends StatefulWidget {
  const ScrollAnimatedWidget({
    super.key,
    required this.child,
    this.animationDuration = const Duration(milliseconds: 600),
    this.slideDistance = 50.0,
    this.fadeOpacity = 0.0,
    this.scaleFrom = 0.8,
    this.animateFrom = ScrollAnimationDirection.bottom,
  });

  final Widget child;
  final Duration animationDuration;
  final double slideDistance;
  final double fadeOpacity;
  final double scaleFrom;
  final ScrollAnimationDirection animateFrom;

  @override
  State<ScrollAnimatedWidget> createState() => _ScrollAnimatedWidgetState();
}

enum ScrollAnimationDirection { bottom, top, left, right }

class _ScrollAnimatedWidgetState extends State<ScrollAnimatedWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;
  bool _hasAnimated = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: widget.fadeOpacity, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    Offset beginOffset;
    switch (widget.animateFrom) {
      case ScrollAnimationDirection.bottom:
        beginOffset = Offset(0, widget.slideDistance / 100);
        break;
      case ScrollAnimationDirection.top:
        beginOffset = Offset(0, -widget.slideDistance / 100);
        break;
      case ScrollAnimationDirection.left:
        beginOffset = Offset(-widget.slideDistance / 100, 0);
        break;
      case ScrollAnimationDirection.right:
        beginOffset = Offset(widget.slideDistance / 100, 0);
        break;
    }

    _slideAnimation = Tween<Offset>(begin: beginOffset, end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeOutBack,
          ),
        );

    _scaleAnimation = Tween<double>(begin: widget.scaleFrom, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _checkIfVisible() {
    if (!_hasAnimated && mounted) {
      final RenderBox? renderBox = context.findRenderObject() as RenderBox?;
      if (renderBox != null && renderBox.hasSize) {
        final position = renderBox.localToGlobal(Offset.zero);
        final size = MediaQuery.of(context).size;

        // Check if widget is visible in viewport
        if (position.dy < size.height * 0.8 &&
            position.dy + renderBox.size.height > 0) {
          _hasAnimated = true;
          _animationController.forward();
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkIfVisible());

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: ScaleTransition(scale: _scaleAnimation, child: widget.child),
          ),
        );
      },
    );
  }
}
