import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CardState {
  const CardState({this.inWallet = false, this.frozen = false});
  final bool inWallet, frozen;

  CardState copyWith({bool? inWallet, bool? frozen}) => CardState(
    inWallet: inWallet ?? this.inWallet,
    frozen: frozen ?? this.frozen,
  );
}

/// Nothing secret is saved here, only on and off choices.
class CardCubit extends Cubit<CardState> {
  CardCubit(this.preferences)
    : super(
        CardState(
          inWallet: preferences.getBool('inWallet') ?? false,
          frozen: preferences.getBool('frozen') ?? false,
        ),
      );
  final SharedPreferences preferences;

  Future<void> markAddedToWallet() async {
    emit(state.copyWith(inWallet: true));
    await preferences.setBool('inWallet', true);
  }

  Future<void> setFrozen(bool frozen) async {
    emit(state.copyWith(frozen: frozen));
    await preferences.setBool('frozen', frozen);
  }
}
