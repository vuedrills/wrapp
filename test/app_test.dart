import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wrapp/app.dart';
import 'package:wrapp/data/dashboard_mapper.dart';
import 'package:wrapp/data/dashboard_repository.dart';
import 'package:wrapp/data/demo_failures.dart';
import 'package:wrapp/models/models.dart';

class FakeRepository implements DashboardRepository {
  bool failNext = false;
  @override
  Future<Dashboard> fetch() async {
    if (failNext) {
      failNext = false;
      throw Exception('offline');
    }
    final text = File('assets/data/dashboard.json').readAsStringSync();
    return dashboardFromJson(
      jsonDecode(text) as Map<String, dynamic>,
      DateTime.now(),
    );
  }
}

/// Preferences kept in memory, empty at the start of each call.
Future<SharedPreferences> emptyPreferences() {
  SharedPreferences.setMockInitialValues({});
  return SharedPreferences.getInstance();
}

Future<void> pumpApp(WidgetTester tester, [FakeRepository? repository]) async {
  await tester.pumpWidget(
    WireremitApp(
      repository: repository ?? FakeRepository(),
      preferences: await emptyPreferences(),
      failures: FailureSwitch(),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('shows an error, then recovers', (tester) async {
    await pumpApp(tester, FakeRepository()..failNext = true);
    expect(find.text('We could not load your account'), findsOneWidget);

    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('Rudo'), findsOneWidget);
  });
}
