import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/arena_theme.dart';
import 'package:flutter_application_1/arena_home_screen.dart';

void main() {
  testWidgets('captures Arena home screen golden', (tester) async {
    await tester.binding.setSurfaceSize(const Size(375, 1746));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await _loadFonts();
    await tester.pumpWidget(
      const MaterialApp(home: ArenaHomeScreen()),
    );
    final context = tester.element(find.byType(MaterialApp));
    await tester.runAsync(() async {
      await Future.wait([
        precacheImage(const AssetImage(ArenaAssets.scheduleArt), context),
        precacheImage(const AssetImage(ArenaAssets.tableArt), context),
        precacheImage(const AssetImage(ArenaAssets.arenaMetricsArt), context),
        precacheImage(const AssetImage(ArenaAssets.leaderboardArt), context),
      ]);
    });
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle(const Duration(milliseconds: 250));

    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/arena_home_render.png'),
    );
  });
}

Future<void> _loadFonts() async {
  final bebasNeue = FontLoader('BebasNeue')
    ..addFont(rootBundle.load('assets/fonts/BebasNeue-Regular.ttf'));
  final manrope = FontLoader('Manrope')
    ..addFont(rootBundle.load('assets/fonts/Manrope-Regular.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Manrope-Bold.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Manrope-ExtraBold.ttf'));
  final plusJakartaSans = FontLoader('PlusJakartaSans')
    ..addFont(rootBundle.load('assets/fonts/PlusJakartaSans-Regular.ttf'))
    ..addFont(rootBundle.load('assets/fonts/PlusJakartaSans-Medium.ttf'))
    ..addFont(rootBundle.load('assets/fonts/PlusJakartaSans-Bold.ttf'));

  await Future.wait([bebasNeue.load(), manrope.load(), plusJakartaSans.load()]);
}
