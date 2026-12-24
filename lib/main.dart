import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'ads/mobile_game_ads.dart';
import 'analytics/game_analytics.dart';
import 'app.dart';
import 'audio/music_audio.dart';
import 'data/progress_repository.dart';
import 'game/art_library.dart';
import 'update/update_checker.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  // Art loads in the background; the game draws stand-ins until it is ready.
  ArtLibrary.instance.load();
  final progress = await ProgressRepository.load();
  final audio = MusicAudio()..preload();
  final ads = MobileGameAds();
  runApp(DwarkaRunApp(progress: progress, analytics: NoopAnalytics(), audio: audio, ads: ads, updateChecker: UpdateChecker.forPlatform()));
  unawaited(ads.initialize());
}
