import 'package:flutter/material.dart';

class SplashScreenConfig {
  final Duration initialDelay;
  final Duration scaleAnimationDuration;
  final Duration fadeOutDuration;
  final double initialScale;
  final double finalScale;
  final Curve scaleAnimationCurve;
  final Curve fadeOutCurve;

  const SplashScreenConfig({
    this.initialDelay = const Duration(milliseconds: 500),
    this.scaleAnimationDuration = const Duration(milliseconds: 1200),
    this.fadeOutDuration = const Duration(milliseconds: 800),
    this.initialScale = 3.0,
    this.finalScale = 1.0,
    this.scaleAnimationCurve = Curves.easeOutBack,
    this.fadeOutCurve = Curves.easeInOut,
  });

  Duration get totalDuration =>
      initialDelay + scaleAnimationDuration + fadeOutDuration;
}

class SplashScreenVm extends ChangeNotifier {
  bool _isLogoVisible = false;
  bool _isAnimatingScale = false;
  bool _isFadingOut = false;
  bool _isComplete = false;

  bool get isLogoVisible => _isLogoVisible;
  bool get isAnimatingScale => _isAnimatingScale;
  bool get isFadingOut => _isFadingOut;
  bool get isComplete => _isComplete;

  void showLogo() {
    _isLogoVisible = true;
    notifyListeners();
  }

  void startScaleAnimation() {
    _isAnimatingScale = true;
    notifyListeners();
  }

  void startFadeOut() {
    _isFadingOut = true;
    notifyListeners();
  }

  void complete() {
    _isComplete = true;
    notifyListeners();
  }

  void reset() {
    _isLogoVisible = false;
    _isAnimatingScale = false;
    _isFadingOut = false;
    _isComplete = false;
    notifyListeners();
  }
}
