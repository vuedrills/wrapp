@Tags(['golden'])
library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wrapp_ui/wrapp_ui.dart';

/// Without this, test text is drawn as blank boxes.
Future<void> loadFonts() async {
  final loader = FontLoader('Poppins');
  for (final weight in ['Regular', 'Medium', 'SemiBold']) {
    final bytes = File('assets/fonts/Poppins-$weight.ttf').readAsBytesSync();
    loader.addFont(Future.value(ByteData.sublistView(bytes)));
  }
  await loader.load();
}

void main() {
  setUpAll(loadFonts);

  for (final brightness in Brightness.values) {
    testWidgets('card tile, ${brightness.name}', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 120);
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: appTheme(brightness),
          home: const Scaffold(
            body: Padding(
              padding: EdgeInsets.all(Space.screen),
              child: CardTile(
                title: 'Wrapp Visa',
                subtitle: '•••• 4417',
                status: StatusChip('In wallet', tone: Tone.success),
              ),
            ),
          ),
        ),
      );

      await expectLater(
        find.byType(Scaffold),
        matchesGoldenFile('goldens/card_tile_${brightness.name}.png'),
      );
    });
  }
}
