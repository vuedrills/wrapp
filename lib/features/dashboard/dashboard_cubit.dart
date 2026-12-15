import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wrapp/data/dashboard_repository.dart';
import 'package:wrapp/models/models.dart';

sealed class DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardFailed extends DashboardState {}

class DashboardReady extends DashboardState {
  DashboardReady(this.data, {this.refreshFailed = false});
  final Dashboard data;
  final bool refreshFailed;
}

class DashboardCubit extends Cubit<DashboardState> {
  DashboardCubit(this.repository) : super(DashboardLoading());
  final DashboardRepository repository;
  Future<void> load() async {
    emit(DashboardLoading());
    await refresh();
  }

  Future<void> refresh() async {
    try {
      final data = await repository.fetch();
      if (!isClosed) emit(DashboardReady(data));
    } catch (error, stackTrace) {
      if (isClosed) return;
      addError(error, stackTrace);
      final current = state;
      if (current is DashboardReady) {
        emit(DashboardReady(current.data, refreshFailed: true));
      } else {
        emit(DashboardFailed());
      }
    }
  }
}
