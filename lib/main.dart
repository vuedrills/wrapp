import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wrapp/app.dart';
import 'package:wrapp/data/dashboard_repository.dart';
import 'package:wrapp/data/demo_failures.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferences = await SharedPreferences.getInstance();

  final failures = FailureSwitch();
  runApp(
    WireremitApp(
      repository: SwitchableRepository(AssetDashboardRepository(), failures),
      preferences: preferences,
      failures: failures,
    ),
  );
}
