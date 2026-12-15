import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wrapp/data/dashboard_repository.dart';
import 'package:wrapp/data/demo_failures.dart';
import 'package:wrapp/features/card/card_cubit.dart';
import 'package:wrapp/features/dashboard/dashboard_cubit.dart';
import 'package:wrapp/features/home/home_shell.dart';
import 'package:wrapp/features/settings/settings_cubit.dart';
import 'package:wrapp_ui/wrapp_ui.dart';

class WireremitApp extends StatelessWidget {
  const WireremitApp({
    super.key,
    required this.repository,
    required this.preferences,
    required this.failures,
  });

  final DashboardRepository repository;
  final SharedPreferences preferences;
  final FailureSwitch failures;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [RepositoryProvider.value(value: repository)],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => DashboardCubit(repository)..load()),
          BlocProvider(create: (_) => SettingsCubit(preferences)),
          BlocProvider(create: (_) => CardCubit(preferences)),
          RepositoryProvider.value(value: failures),
        ],
        child: BlocSelector<SettingsCubit, SettingsState, AppTheme>(
          selector: (state) => state.theme,
          builder: (context, theme) => MaterialApp(
            title: 'Wrapp',
            theme: appTheme(Brightness.light),
            debugShowCheckedModeBanner: false,
            darkTheme: appTheme(Brightness.dark),
            themeMode: switch (theme) {
              AppTheme.system => ThemeMode.system,
              AppTheme.light => ThemeMode.light,
              AppTheme.dark => ThemeMode.dark,
            },
            home: const HomeShell(),
          ),
        ),
      ),
    );
  }
}
