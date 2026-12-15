import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:wrapp/data/dashboard_mapper.dart';
import 'package:wrapp/models/models.dart';

abstract interface class DashboardRepository {
  Future<Dashboard> fetch();
}

class AssetDashboardRepository implements DashboardRepository {
  @override
  Future<Dashboard> fetch() async {
    await Future<void>.delayed(const Duration(milliseconds: 900));
    final text = await rootBundle.loadString('assets/data/dashboard.json');
    final json = jsonDecode(text) as Map<String, dynamic>;
    return dashboardFromJson(json, DateTime.now());
  }
}
