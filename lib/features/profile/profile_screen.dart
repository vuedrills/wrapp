import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wrapp/data/demo_failures.dart';
import 'package:wrapp/features/dashboard/dashboard_cubit.dart';
import 'package:wrapp/features/settings/settings_cubit.dart';
import 'package:wrapp_ui/wrapp_ui.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<SettingsCubit>().state.theme;
    final heading = context.text.titleMedium;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(Space.screen),
        children: [
          Text('Appearance', style: heading),
          const SizedBox(height: Space.sm),
          SegmentedButton<AppTheme>(
            segments: const [
              ButtonSegment(value: AppTheme.system, label: Text('System')),
              ButtonSegment(value: AppTheme.light, label: Text('Light')),
              ButtonSegment(value: AppTheme.dark, label: Text('Dark')),
            ],
            selected: {theme},
            showSelectedIcon: false,
            onSelectionChanged: (s) =>
                context.read<SettingsCubit>().setTheme(s.first),
          ),
          const SizedBox(height: Space.xl),
          Text('Demo', style: heading),
          const SizedBox(height: Space.sm),
          OutlinedButton(
            onPressed: () {
              context.read<FailureSwitch>().failNext();
              context.read<DashboardCubit>().load();
            },
            child: const Text('Demo: fail loading'),
          ),
        ],
      ),
    );
  }
}
