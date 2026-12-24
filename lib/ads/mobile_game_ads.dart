import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'game_ads.dart';

/// Google Mobile Ads implementation. Release builds use this app's production
/// AdMob unit IDs (overridable via `--dart-define`). Debug and profile builds
/// use Google's sample test ad unit IDs to avoid invalid live traffic.
class MobileGameAds implements GameAds {
  static const _androidRewardedId = String.fromEnvironment(
    'ADMOB_ANDROID_REWARDED_ID',
    defaultValue: 'ca-app-pub-7762355079138202/8352630018',
  );
  static const _iosRewardedId = String.fromEnvironment(
    'ADMOB_IOS_REWARDED_ID',
    defaultValue: 'ca-app-pub-7762355079138202/8836534109',
  );
  static const _androidInterstitialId = String.fromEnvironment(
    'ADMOB_ANDROID_INTERSTITIAL_ID',
    defaultValue: 'ca-app-pub-7762355079138202/1487838766',
  );
  static const _iosInterstitialId = String.fromEnvironment(
    'ADMOB_IOS_INTERSTITIAL_ID',
    defaultValue: 'ca-app-pub-7762355079138202/5994748340',
  );

  static const _testAndroidRewardedId = 'ca-app-pub-3940256099942544/5224354917';
  static const _testIosRewardedId = 'ca-app-pub-3940256099942544/1712485313';
  static const _testAndroidInterstitialId =
      'ca-app-pub-3940256099942544/1033173712';
  static const _testIosInterstitialId =
      'ca-app-pub-3940256099942544/4411468910';

  final ValueNotifier<bool> _rewardedReady = ValueNotifier(false);
  final ValueNotifier<bool> _privacyOptionsRequired = ValueNotifier(false);
  RewardedAd? _rewarded;
  InterstitialAd? _interstitial;
  Timer? _rewardedRetry;
  Timer? _interstitialRetry;
  int _rewardedRetries = 0;
  int _interstitialRetries = 0;
  bool _disposed = false;
  bool _supported = false;
  bool _consentChecked = false;
  bool _sdkInitialized = false;
  bool _initializing = false;
  int _resultsSinceInterstitial = 0;

  @override
  ValueListenable<bool> get rewardedReady => _rewardedReady;

  @override
  ValueListenable<bool> get privacyOptionsRequired => _privacyOptionsRequired;

  Future<void> initialize() async {
    _supported =
        !kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.android ||
            defaultTargetPlatform == TargetPlatform.iOS);
    if (!_supported) return;

    // This build is listed as suitable for children. Restrict ad requests to
    // child treatment and G-rated creatives until the publisher changes that
    // declared audience and reviews the applicable requirements.
    await MobileAds.instance.updateRequestConfiguration(
      RequestConfiguration(
        ageRestrictedTreatment: AgeRestrictedTreatment.child,
        maxAdContentRating: MaxAdContentRating.g,
      ),
    );

    ConsentInformation.instance.requestConsentInfoUpdate(
      ConsentRequestParameters(tagForUnderAgeOfConsent: true),
      () async {
        await ConsentForm.loadAndShowConsentFormIfRequired((_) async {
          _consentChecked = true;
          await _refreshPrivacyOptionsRequirement();
          await _initializeIfPermitted();
        });
      },
      (_) async {
        // UMP can still permit requests based on a valid prior choice.
        _consentChecked = true;
        await _refreshPrivacyOptionsRequirement();
        await _initializeIfPermitted();
      },
    );
  }

  Future<void> _initializeIfPermitted() async {
    if (!_supported || !_consentChecked || _sdkInitialized || _initializing)
      return;
    _initializing = true;
    try {
      if (!await ConsentInformation.instance.canRequestAds()) return;
      await MobileAds.instance.initialize();
      _sdkInitialized = true;
      _loadRewarded();
      _loadInterstitial();
    } finally {
      _initializing = false;
    }
  }

  Future<void> _refreshPrivacyOptionsRequirement() async {
    _privacyOptionsRequired.value =
        await ConsentInformation.instance
            .getPrivacyOptionsRequirementStatus() ==
        PrivacyOptionsRequirementStatus.required;
  }

  String? get _rewardedId => switch (defaultTargetPlatform) {
    TargetPlatform.android =>
      kReleaseMode ? _androidRewardedId : _testAndroidRewardedId,
    TargetPlatform.iOS => kReleaseMode ? _iosRewardedId : _testIosRewardedId,
    _ => null,
  };

  String? get _interstitialId => switch (defaultTargetPlatform) {
    TargetPlatform.android =>
      kReleaseMode ? _androidInterstitialId : _testAndroidInterstitialId,
    TargetPlatform.iOS =>
      kReleaseMode ? _iosInterstitialId : _testIosInterstitialId,
    _ => null,
  };

  static Duration _retryDelay(int attempt) {
    final seconds = (15 * (1 << attempt.clamp(0, 3))).clamp(15, 120);
    return Duration(seconds: seconds);
  }

  void _loadRewarded() {
    final id = _rewardedId;
    if (_disposed || !_sdkInitialized || id == null || _rewarded != null) return;
    _rewardedRetry?.cancel();
    RewardedAd.load(
      adUnitId: id,
      request: const AdRequest(nonPersonalizedAds: true),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          if (_disposed) {
            ad.dispose();
            return;
          }
          _rewardedRetries = 0;
          _rewarded = ad;
          _rewardedReady.value = true;
        },
        onAdFailedToLoad: (_) {
          _rewardedReady.value = false;
          if (_disposed) return;
          final delay = _retryDelay(_rewardedRetries++);
          _rewardedRetry = Timer(delay, _loadRewarded);
        },
      ),
    );
  }

  void _loadInterstitial() {
    final id = _interstitialId;
    if (_disposed || !_sdkInitialized || id == null || _interstitial != null) {
      return;
    }
    _interstitialRetry?.cancel();
    InterstitialAd.load(
      adUnitId: id,
      request: const AdRequest(nonPersonalizedAds: true),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          if (_disposed) {
            ad.dispose();
            return;
          }
          _interstitialRetries = 0;
          _interstitial = ad;
        },
        onAdFailedToLoad: (_) {
          _interstitial = null;
          if (_disposed) return;
          final delay = _retryDelay(_interstitialRetries++);
          _interstitialRetry = Timer(delay, _loadInterstitial);
        },
      ),
    );
  }

  @override
  Future<bool> showRewarded() async {
    final ad = _rewarded;
    if (ad == null || !_rewardedReady.value) return false;
    _rewarded = null;
    _rewardedReady.value = false;
    var earned = false;
    final result = Completer<bool>();
    ad.fullScreenContentCallback = FullScreenContentCallback<RewardedAd>(
      onAdDismissedFullScreenContent: (closedAd) {
        closedAd.dispose();
        _loadRewarded();
        if (!result.isCompleted) result.complete(earned);
      },
      onAdFailedToShowFullScreenContent: (failedAd, _) {
        failedAd.dispose();
        _loadRewarded();
        if (!result.isCompleted) result.complete(false);
      },
    );
    ad.show(onUserEarnedReward: (_, __) => earned = true);
    return result.future;
  }

  @override
  Future<void> showInterstitialIfDue() async {
    if (!_supported || _disposed) return;
    _resultsSinceInterstitial++;
    if (_resultsSinceInterstitial < 3) return;
    final ad = _interstitial;
    if (ad == null) {
      // Keep the counter due and retry loading so the next exit can show an ad.
      _loadInterstitial();
      return;
    }
    _resultsSinceInterstitial = 0;
    _interstitial = null;
    _loadInterstitial();
    final dismissed = Completer<void>();
    ad.fullScreenContentCallback = FullScreenContentCallback<InterstitialAd>(
      onAdDismissedFullScreenContent: (closedAd) {
        closedAd.dispose();
        if (!dismissed.isCompleted) dismissed.complete();
      },
      onAdFailedToShowFullScreenContent: (failedAd, _) {
        failedAd.dispose();
        if (!dismissed.isCompleted) dismissed.complete();
      },
    );
    ad.show();
    await dismissed.future;
  }

  @override
  Future<void> showPrivacyOptions() async {
    if (!_supported || !_privacyOptionsRequired.value) return;
    await ConsentForm.showPrivacyOptionsForm((_) async {
      await _initializeIfPermitted();
    });
  }

  void dispose() {
    _disposed = true;
    _rewardedRetry?.cancel();
    _interstitialRetry?.cancel();
    _rewarded?.dispose();
    _interstitial?.dispose();
    _rewardedReady.dispose();
    _privacyOptionsRequired.dispose();
  }
}
