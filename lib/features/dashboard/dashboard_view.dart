import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wrapp/features/dashboard/dashboard_cubit.dart';
import 'package:wrapp_ui/wrapp_ui.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({
    super.key,
    required this.loading,
    required this.errorTitle,
    this.errorMessage = 'Check your connection and try again.',
    required this.ready,
  });
  final Widget loading;
  final String errorTitle, errorMessage;
  final Widget Function(BuildContext context, DashboardReady state) ready;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardCubit, DashboardState>(
      builder: (context, state) => switch (state) {
        DashboardLoading() => loading,
        DashboardFailed() => SingleChildScrollView(
          padding: const EdgeInsets.all(Space.screen),
          child: StateView(
            icon: Icons.warning_amber_outlined,
            tone: Tone.error,
            title: errorTitle,
            message: errorMessage,
            actionLabel: 'Try again',
            onAction: () => context.read<DashboardCubit>().load(),
          ),
        ),
        DashboardReady() => ready(context, state),
      },
    );
  }
}
