import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppTheme { system, light, dark }

class SettingsState {
  const SettingsState({
    this.theme = AppTheme.system,
    this.balanceHidden = false,
  });
  final AppTheme theme;
  final bool balanceHidden;
  SettingsState copyWith({AppTheme? theme, bool? balanceHidden}) {
    return SettingsState(
      theme: theme ?? this.theme,
      balanceHidden: balanceHidden ?? this.balanceHidden,
    );
  }
}

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this.preferences) : super(_load(preferences));
  final SharedPreferences preferences;
  static SettingsState _load(SharedPreferences saved) {
    return SettingsState(
      theme:
          AppTheme.values.asNameMap()[saved.getString('theme')] ??
          AppTheme.system,
      balanceHidden: saved.getBool('balanceHidden') ?? false,
    );
  }

  Future<void> setTheme(AppTheme theme) async {
    emit(state.copyWith(theme: theme));
    await preferences.setString('theme', theme.name);
  }

  Future<void> toggleBalance() async {
    final hidden = !state.balanceHidden;
    emit(state.copyWith(balanceHidden: hidden));
    await preferences.setBool('balanceHidden', hidden);
  }
}
