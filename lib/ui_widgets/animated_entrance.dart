import 'package:flutter/material.dart';

/// Configuration for entrance animations
class EntranceAnimationConfig {
  const EntranceAnimationConfig({
    this.duration = const Duration(milliseconds: 600),
    this.delay = Duration.zero,
    this.fadeEnabled = true,
    this.slideEnabled = true,
    this.scaleEnabled = false,
    this.fadeBegin = 0.0,
    this.fadeEnd = 1.0,
    this.fadeCurve = const Interval(0, 0.6, curve: Curves.easeOut),
    this.slideBegin = const Offset(0, 0.3),
    this.slideEnd = Offset.zero,
    this.slideCurve = const Interval(0, 0.7, curve: Curves.easeOutCubic),
    this.scaleBegin = 0.8,
    this.scaleEnd = 1.0,
    this.scaleCurve = const Interval(0, 0.6, curve: Curves.easeOutBack),
  });

  final Duration duration;
  final Duration delay;

  // Fade config
  final bool fadeEnabled;
  final double fadeBegin;
  final double fadeEnd;
  final Curve fadeCurve;

  // Slide config
  final bool slideEnabled;
  final Offset slideBegin;
  final Offset slideEnd;
  final Curve slideCurve;

  // Scale config
  final bool scaleEnabled;
  final double scaleBegin;
  final double scaleEnd;
  final Curve scaleCurve;

  /// Copy with method for easy customization
  EntranceAnimationConfig copyWith({
    Duration? duration,
    Duration? delay,
    bool? fadeEnabled,
    bool? slideEnabled,
    bool? scaleEnabled,
    double? fadeBegin,
    double? fadeEnd,
    Curve? fadeCurve,
    Offset? slideBegin,
    Offset? slideEnd,
    Curve? slideCurve,
    double? scaleBegin,
    double? scaleEnd,
    Curve? scaleCurve,
  }) {
    return EntranceAnimationConfig(
      duration: duration ?? this.duration,
      delay: delay ?? this.delay,
      fadeEnabled: fadeEnabled ?? this.fadeEnabled,
      slideEnabled: slideEnabled ?? this.slideEnabled,
      scaleEnabled: scaleEnabled ?? this.scaleEnabled,
      fadeBegin: fadeBegin ?? this.fadeBegin,
      fadeEnd: fadeEnd ?? this.fadeEnd,
      fadeCurve: fadeCurve ?? this.fadeCurve,
      slideBegin: slideBegin ?? this.slideBegin,
      slideEnd: slideEnd ?? this.slideEnd,
      slideCurve: slideCurve ?? this.slideCurve,
      scaleBegin: scaleBegin ?? this.scaleBegin,
      scaleEnd: scaleEnd ?? this.scaleEnd,
      scaleCurve: scaleCurve ?? this.scaleCurve,
    );
  }
}

/// Predefined animation presets for common use cases
class EntrancePresets {
  EntrancePresets._();

  /// Default bottom sheet entrance - fade + slide up + slight scale
  static const bottomSheet = EntranceAnimationConfig(
    duration: Duration(milliseconds: 800),
    scaleEnabled: true,
    scaleBegin: 0.85,
  );
}

class AnimatedEntrance extends StatefulWidget {
  const AnimatedEntrance({
    super.key,
    required this.child,
    this.config,
    this.preset,
    this.delay,
    this.onAnimationComplete,
    this.autoStart = true,
  }) : assert(
         config != null || preset != null,
         'Either config or preset must be provided',
       );

  final Widget child;

  final EntranceAnimationConfig? config;

  final EntranceAnimationConfig? preset;

  final Duration? delay;

  final VoidCallback? onAnimationComplete;

  final bool autoStart;

  @override
  State<AnimatedEntrance> createState() => AnimatedEntranceState();
}

class AnimatedEntranceState extends State<AnimatedEntrance>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;

  EntranceAnimationConfig get _config =>
      widget.config ?? widget.preset ?? EntrancePresets.bottomSheet;

  @override
  void initState() {
    super.initState();
    _setupAnimations();

    if (widget.autoStart) {
      _startAnimation();
    }
  }

  void _setupAnimations() {
    _controller = AnimationController(duration: _config.duration, vsync: this);

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onAnimationComplete?.call();
      }
    });

    // Fade animation
    _fadeAnimation = Tween<double>(
      begin: _config.fadeEnabled ? _config.fadeBegin : 1.0,
      end: _config.fadeEnd,
    ).animate(CurvedAnimation(parent: _controller, curve: _config.fadeCurve));

    // Slide animation
    _slideAnimation = Tween<Offset>(
      begin: _config.slideEnabled ? _config.slideBegin : Offset.zero,
      end: _config.slideEnd,
    ).animate(CurvedAnimation(parent: _controller, curve: _config.slideCurve));

    // Scale animation
    _scaleAnimation = Tween<double>(
      begin: _config.scaleEnabled ? _config.scaleBegin : 1.0,
      end: _config.scaleEnd,
    ).animate(CurvedAnimation(parent: _controller, curve: _config.scaleCurve));
  }

  void _startAnimation() {
    final delay = widget.delay ?? _config.delay;
    if (delay > Duration.zero) {
      Future.delayed(delay, () {
        if (mounted) _controller.forward();
      });
    } else {
      _controller.forward();
    }
  }

  /// Public method to manually start animation
  void startAnimation() => _startAnimation();

  /// Public method to reverse animation
  void reverseAnimation() => _controller.reverse();

  /// Public method to reset animation
  void resetAnimation() {
    _controller.reset();
    _startAnimation();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        var result = child!;

        // Apply scale if enabled
        if (_config.scaleEnabled) {
          result = ScaleTransition(scale: _scaleAnimation, child: result);
        }

        // Apply slide if enabled
        if (_config.slideEnabled) {
          result = SlideTransition(position: _slideAnimation, child: result);
        }

        // Apply fade if enabled
        if (_config.fadeEnabled) {
          result = FadeTransition(opacity: _fadeAnimation, child: result);
        }

        return result;
      },
      child: widget.child,
    );
  }
}

extension AnimatedEntranceExtension on Widget {
  Widget withEntrance(
    EntranceAnimationConfig preset, {
    Duration? delay,
    VoidCallback? onComplete,
  }) {
    return AnimatedEntrance(
      preset: preset,
      delay: delay,
      onAnimationComplete: onComplete,
      child: this,
    );
  }
}
