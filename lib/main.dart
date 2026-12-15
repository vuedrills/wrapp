import 'package:flutter/material.dart';
import 'package:wrapp/app.dart';
import 'package:wrapp/data/dashboard_repository.dart';
import 'package:wrapp/data/demo_failures.dart';

Future<void> main() async {
  final failures = FailureSwitch();
  runApp(
    WireremitApp(
      repository: SwitchableRepository(AssetDashboardRepository(), failures),
    ),
  );
}
