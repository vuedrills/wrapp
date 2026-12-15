import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wrapp/features/activity/activity_row.dart';
import 'package:wrapp/features/dashboard/dashboard_cubit.dart';
import 'package:wrapp/features/dashboard/dashboard_view.dart';
import 'package:wrapp/models/models.dart';
import 'package:wrapp_ui/wrapp_ui.dart';

class ActivityScreen extends StatefulWidget {
  const ActivityScreen({super.key});

  @override
  State<StatefulWidget> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen> {
  ActivityStatus? _filter;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Activity')),

    body: DashboardView(
      errorTitle: 'We could not load your activity',
      loading: Loading(
        'Loading your activity',
        child: ListView.separated(
          padding: const EdgeInsets.all(Space.screen),
          itemCount: 8,
          separatorBuilder: (_, _) => const SizedBox(height: Space.md),
          itemBuilder: (_, _) => const Skeleton(height: 56),
        ),
      ),
      ready: (context, state) => _list(context, state.data),
    ),
  );

  Widget _list(BuildContext context, Dashboard data) {
    final items = _filter == null
        ? data.activity
        : data.activity.where((a) => a.status == _filter).toList();
    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: Space.screen),
          child: Row(
            children: [
              for (final status in [null, ...ActivityStatus.values])
                Padding(
                  padding: const EdgeInsets.only(right: Space.sm),
                  child: FilterChip(
                    label: Text(status == null ? 'All' : status.label),
                    selected: status == _filter,
                    showCheckmark: false,
                    selectedColor: context.colors.primary,
                    labelStyle: context.text.bodySmall!.copyWith(
                      color: status == _filter
                          ? context.colors.onPrimary
                          : context.colors.text,
                    ),
                    shape: const StadiumBorder(),
                    onSelected: (_) => setState(() => _filter = status),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () => context.read<DashboardCubit>().refresh(),
            child: items.isEmpty
                ? ListView(
                    padding: const EdgeInsets.all(Space.screen),
                    children: const [
                      StateView(
                        icon: Icons.list_alt_outlined,
                        title: 'Nothing here yet',
                        message: 'Matching payments will show here.',
                      ),
                    ],
                  )
                : ListView.builder(
                    // A new list per filter starts back at the top.
                    key: ValueKey(_filter),
                    padding: const EdgeInsets.symmetric(
                      horizontal: Space.screen,
                      vertical: Space.sm,
                    ),
                    // Rows share a height, so the list can jump anywhere
                    // without laying out the rows in between.
                    prototypeItem: ActivityRow(
                      items.first,
                      now: data.updatedAt,
                    ),
                    itemCount: items.length,
                    itemBuilder: (context, i) =>
                        ActivityRow(items[i], now: data.updatedAt),
                  ),
          ),
        ),
      ],
    );
  }
}
