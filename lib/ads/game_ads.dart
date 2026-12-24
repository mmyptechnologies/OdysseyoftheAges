import 'package:flutter/foundation.dart';

/// Ad placements used by the game. Tests and unsupported platforms use the
/// no-op implementation so they never make network ad requests.
abstract interface class GameAds {
  ValueListenable<bool> get rewardedReady;
  ValueListenable<bool> get privacyOptionsRequired;

  Future<bool> showRewarded();
  Future<void> showInterstitialIfDue();
  Future<void> showPrivacyOptions();
}

class NoopGameAds implements GameAds {
  const NoopGameAds();

  static final ValueNotifier<bool> _notReady = ValueNotifier(false);

  @override
  ValueListenable<bool> get rewardedReady => _notReady;

  @override
  ValueListenable<bool> get privacyOptionsRequired => _notReady;

  @override
  Future<bool> showRewarded() async => false;

  @override
  Future<void> showInterstitialIfDue() async {}

  @override
  Future<void> showPrivacyOptions() async {}
}
