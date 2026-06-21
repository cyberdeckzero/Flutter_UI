import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_application_1/arena_theme.dart';
import 'package:flutter_application_1/arena_home_screen.dart';
import 'package:flutter_application_1/arena_socials_screen.dart';

/// Helper that wraps a widget in MaterialApp, bypassing ArenaShell.
Widget _wrap(Widget child) => MaterialApp(home: child);

void main() {
  testWidgets('renders Arena home screen content', (tester) async {
    await tester.pumpWidget(_wrap(const ArenaHomeScreen()));

    expect(find.text('ARENA'), findsOneWidget);
    expect(find.text('LIVE'), findsOneWidget);
    expect(find.text('RCB VS MI'), findsOneWidget);
    expect(find.text("GOD'S EYE VIEW"), findsOneWidget);
    expect(find.text('MI'), findsOneWidget);
    expect(find.text('176/3'), findsOneWidget);

    expect(find.text('SCHEDULE'), findsOneWidget);
    expect(find.text('TABLE'), findsOneWidget);
    expect(find.text('ARENA\nMETRICS'), findsOneWidget);
    expect(find.text('LEADERBOARD'), findsOneWidget);

    expect(find.text('SOCIALS'), findsOneWidget);
    expect(find.text('REWARDS'), findsOneWidget);
    expect(find.text('VIDEOS'), findsOneWidget);
  });

  testWidgets('uses the ICC image asset instead of text', (tester) async {
    await tester.pumpWidget(_wrap(const ArenaHomeScreen()));

    final iccLogo = find.byWidgetPredicate((widget) {
      if (widget is! Image) return false;
      final provider = widget.image;
      return provider is AssetImage &&
          provider.assetName == 'assets/arena/icc_logo.png';
    });

    expect(iccLogo, findsOneWidget);
    expect(find.text('ICC'), findsNothing);
  });

  testWidgets('section buttons use Figma-sized arrows', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: SectionButton(label: 'SOCIALS')),
    );

    final arrow = tester.widget<SvgPicture>(find.byType(SvgPicture));

    expect(arrow.width, 9.932);
    expect(arrow.height, 8.213);
  });

  testWidgets('Story cards use player photos with Flutter overlays', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: StoryCardRow()));

    // Uses StoryCard (Flutter widget), not ExactAssetCard (baked PNG)
    expect(find.byType(StoryCard), findsNWidgets(2));
    expect(find.text('TATA IPL 2026'), findsNWidgets(2));
    expect(find.text('David Warner'), findsOneWidget);
    expect(find.text('Rishabh Pant'), findsOneWidget);
  });

  testWidgets(
    'shortcut cards use inner artwork assets instead of baked full-card images',
    (tester) async {
      await tester.pumpWidget(const MaterialApp(home: FeatureGrid()));

      const bakedShortcutAssets = {
        ArenaAssets.scheduleCard,
        ArenaAssets.tableCard,
        ArenaAssets.arenaMetricsCard,
        ArenaAssets.leaderboardCard,
      };

      for (final asset in bakedShortcutAssets) {
        final cardImage = find.byWidgetPredicate((widget) {
          if (widget is! Image) return false;
          final provider = widget.image;
          return provider is AssetImage && provider.assetName == asset;
        });

        expect(cardImage, findsNothing);
      }

      const innerArtworkAssets = {
        'assets/arena/framelink/schedule_art.jpg',
        'assets/arena/framelink/table_art.jpg',
        'assets/arena/framelink/arena_metrics_art.jpg',
        'assets/arena/framelink/leaderboard_art.jpg',
      };

      for (final asset in innerArtworkAssets) {
        final artworkImage = find.byWidgetPredicate((widget) {
          if (widget is! Image) return false;
          final provider = widget.image;
          return provider is AssetImage && provider.assetName == asset;
        });

        expect(artworkImage, findsOneWidget);
      }

      expect(find.byType(FeatureTile), findsNWidgets(4));
    },
  );

  // --- Socials screen tests ---

  testWidgets('renders Socials screen content', (tester) async {
    await tester.pumpWidget(_wrap(const ArenaSocialsScreen()));

    expect(find.text('Socials'), findsOneWidget);
    expect(find.text('Share'), findsOneWidget);
    expect(find.text('Match Threads'), findsOneWidget);
    expect(find.text('General Forum'), findsOneWidget);
    expect(find.text('Metrics'), findsOneWidget);
    expect(find.text('Ask me anything'), findsOneWidget);
    expect(find.text('Trivia'), findsOneWidget);
    expect(find.text('Facts'), findsOneWidget);
  });

  testWidgets('Socials screen renders all 6 bento cards', (tester) async {
    await tester.pumpWidget(_wrap(const ArenaSocialsScreen()));

    expect(find.byType(BentoCard), findsNWidgets(6));
  });

  testWidgets('Socials Share button renders arrow SVG', (tester) async {
    await tester.pumpWidget(_wrap(const ArenaSocialsScreen()));

    final svgPictures = find.byType(SvgPicture);
    // At least the logo mark and the share arrow
    expect(svgPictures, findsAtLeast(2));
  });

  testWidgets('Socials screen uses exported status bar assets', (tester) async {
    await tester.pumpWidget(_wrap(const ArenaSocialsScreen()));

    for (final dimensions in [
      (width: 28.42616844177246, height: 11.0888671875),
      (width: 66.6612548828125, height: 11.336018562316895),
    ]) {
      final svg = find.byWidgetPredicate((widget) {
        return widget is SvgPicture &&
            widget.width == dimensions.width &&
            widget.height == dimensions.height;
      });

      expect(svg, findsOneWidget);
    }
  });

  testWidgets('Socials Facts card uses exported Figma artwork', (tester) async {
    await tester.pumpWidget(_wrap(const ArenaSocialsScreen()));

    final artwork = find.byWidgetPredicate((widget) {
      if (widget is! Image) return false;
      final provider = widget.image;
      return provider is AssetImage &&
          provider.assetName == 'assets/arena/socials/cards/facts_target.png';
    });

    expect(artwork, findsOneWidget);
  });
}
