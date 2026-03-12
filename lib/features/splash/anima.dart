import 'package:agency_banking/features/splash/vm/splash_vm.dart';
import 'package:agency_banking/functional_util/extensions/number.dart';
import 'package:agency_banking/functional_util/log_util.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class AnimatedSplashScreen extends StatefulWidget {
  final Widget child;
  final String nextRoute;
  final SplashScreenConfig config;
  final Color backgroundColor;
  final VoidCallback? onAnimationStart;
  final VoidCallback? onAnimationComplete;

  const AnimatedSplashScreen({
    super.key,
    required this.child,
    required this.nextRoute,
    this.config = const SplashScreenConfig(),
    this.backgroundColor = Colors.white,
    this.onAnimationStart,
    this.onAnimationComplete,
  });

  @override
  State<AnimatedSplashScreen> createState() => _AnimatedSplashScreenState();
}

class _AnimatedSplashScreenState extends State<AnimatedSplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _scaleController;
  late AnimationController _fadeController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startSplashSequence();
  }

  void _initializeAnimations() {
    _scaleController = AnimationController(
      duration: widget.config.scaleAnimationDuration,
      vsync: this,
    );

    _fadeController = AnimationController(
      duration: widget.config.fadeOutDuration,
      vsync: this,
    );

    // Scale animation from large to normal size
    _scaleAnimation =
        Tween<double>(
          begin: widget.config.initialScale,
          end: widget.config.finalScale,
        ).animate(
          CurvedAnimation(
            parent: _scaleController,
            curve: widget.config.scaleAnimationCurve,
          ),
        );

    // Fade out animation
    _fadeAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _fadeController,
        curve: widget.config.fadeOutCurve,
      ),
    );

    _fadeController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onAnimationComplete?.call();
        Log().debug('animation complete ${widget.nextRoute}');
        if (mounted) {
          context.go(widget.nextRoute);
        }
      }
    });
  }

  Future<void> _startSplashSequence() async {
    final splashState = context.read<SplashScreenVm>();
    widget.onAnimationStart?.call();
    await Future.delayed(widget.config.initialDelay);
    if (!mounted) return;
    splashState.showLogo();
    splashState.startScaleAnimation();
    await _scaleController.forward();
    if (!mounted) return;
    await Future.delayed(const Duration(milliseconds: 300));
    if (!mounted) return;
    splashState.startFadeOut();
    await _fadeController.forward();
    if (!mounted) return;
    splashState.complete();
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.backgroundColor,
      body: Consumer<SplashScreenVm>(
        builder: (context, splashState, _) {
          return AnimatedBuilder(
            animation: Listenable.merge([_scaleAnimation, _fadeAnimation]),
            builder: (context, child) {
              return FadeTransition(
                opacity: _fadeAnimation,
                child: Center(
                  child: AnimatedOpacity(
                    opacity: splashState.isLogoVisible ? 1.0 : 0.0,
                    duration: 300.milliseconds,
                    child: Transform.scale(
                      scale: splashState.isAnimatingScale
                          ? _scaleAnimation.value
                          : widget.config.initialScale,
                      child: widget.child,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
