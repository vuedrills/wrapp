import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wrapp/data/dashboard_repository.dart';
import 'package:wrapp/features/dashboard/dashboard_cubit.dart';
import 'package:wrapp_ui/wrapp_ui.dart';

class WireremitApp extends StatelessWidget {
  const WireremitApp({super.key, required this.repository});

  final DashboardRepository repository;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [RepositoryProvider.value(value: repository)],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => DashboardCubit(repository)..load()),
        ],
        child: MaterialApp(
          title: 'Wrapp',
          theme: appTheme(Brightness.light),
          debugShowCheckedModeBanner: false,
          darkTheme: appTheme(Brightness.dark),
          home: const Scaffold(body: Center(child: _Demo())),
        ),
      ),
    );
  }
}

class _Demo extends StatelessWidget {
  const _Demo();

  @override
  Widget build(BuildContext context) => FilledButton(
    onPressed: () => showInfoSheet(
      context,
      title: 'Hello',
      paragraphs: const ['This sheet comes from the copay_ui package.'],
    ),
    child: const Text('Show message'),
  );
}
