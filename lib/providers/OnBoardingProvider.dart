import 'package:dompet_iq/data/services/LocalPrefsService.dart';
import 'package:flutter/material.dart';

class OnBoardingProvider extends ChangeNotifier {
  OnBoardingProvider(this._prefsService) {
    _hasSeenOnboarding = _prefsService.getHasSeenOnBoarding();
  }

  final LocalPrefsService _prefsService;

  late bool _hasSeenOnboarding;
  bool _isUpdating = false;

  bool get hasSeenOnboarding => _hasSeenOnboarding;
  bool get isUpdating => _isUpdating;

  Future<void> completeOnboarding() async {
    if (_hasSeenOnboarding || _isUpdating) return;

    _isUpdating = true;
    notifyListeners();

    try {
      await _prefsService.setHasSeenOnBoarding(true);
      _hasSeenOnboarding = true;
    } finally {
      _isUpdating = false;
      notifyListeners();
    }
  }

  Future<void> resetOnboarding() async {
    if (_isUpdating) return;

    _isUpdating = true;
    notifyListeners();

    try {
      await _prefsService.setHasSeenOnBoarding(false);
      _hasSeenOnboarding = false;
    } finally {
      _isUpdating = false;
      notifyListeners();
    }
  }
}
