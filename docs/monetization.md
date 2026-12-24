# Google Mobile Ads setup

The game has two ad placements:

- **Rewarded revive:** an optional ad on the crash screen grants one revive only after Google confirms the reward.
- **Interstitial:** at most once per three result-screen departures, between runs.

There are no banners during active gameplay. Web builds and tests use the no-op ad service.

## Development

Non-release (`debug` / `profile`) builds automatically use Google's official sample ad-unit IDs so they only return test ads. Never click live ads while testing.

Release builds use the production AdMob app and ad-unit IDs configured in `android/app/src/main/AndroidManifest.xml`, `ios/Runner/Info.plist`, and `lib/ads/mobile_game_ads.dart`:

| Platform | App ID | Rewarded (`Rewarded Revive`) | Interstitial (`Interstitial Between Runs`) |
| --- | --- | --- | --- |
| Android | `ca-app-pub-7762355079138202~7965617203` | `ca-app-pub-7762355079138202/8352630018` | `ca-app-pub-7762355079138202/1487838766` |
| iOS | `ca-app-pub-7762355079138202~9174757099` | `ca-app-pub-7762355079138202/8836534109` | `ca-app-pub-7762355079138202/5994748340` |

You can still override any ad-unit ID at build time with `--dart-define=ADMOB_ANDROID_REWARDED_ID=...`, `ADMOB_ANDROID_INTERSTITIAL_ID`, `ADMOB_IOS_REWARDED_ID`, or `ADMOB_IOS_INTERSTITIAL_ID`.

The app requests non-personalized ads, applies child-directed age treatment, and limits ad content to G. This matches the current store listing's child audience. Revisit the audience setting and ad treatment only after updating the store declarations and reviewing the applicable child and privacy requirements.

## Before a store release

1. Once the app is published on Google Play / App Store, link each store listing to its corresponding AdMob app to complete app readiness and lift limited ad serving.
2. In AdMob, configure privacy messages under **Privacy & messaging** for regions where consent is required. UMP runs before the SDK requests ads and the in-game Settings sheet exposes the privacy-options form when Google requires it.
3. Configure child-appropriate inventory and any Families settings in AdMob. Confirm the exact age groups and store program enrollment before submitting.
4. Update the hosted privacy policy and complete each store's ads, audience, and data disclosures. The Google Mobile Ads SDK may collect/share IP address, app interactions, diagnostics, device identifiers, and ad information; see Google's [Play disclosure](https://developers.google.com/admob/android/privacy/play-data-disclosure) and [App Store disclosure](https://developers.google.com/admob/ios/privacy/data-disclosure). The store forms depend on the SDK version and your account settings, so verify them in the consoles.

AdMob must approve the account and app, and production inventory must be enabled before this integration can earn revenue. Revenue varies with eligible impressions, geography, fill rate, and advertiser demand.
