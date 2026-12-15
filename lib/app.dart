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
          home: const Scaffold(body: Center(child: _Hello())),
        ),
      ),
    );
  }
}

class _Hello extends StatelessWidget {
  const _Hello();

  @override
  Widget build(BuildContext context) =>
      Text('Wrapp', style: context.text.headlineLarge);
}
