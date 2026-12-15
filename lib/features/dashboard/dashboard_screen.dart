import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wrapp/features/activity/activity_row.dart';
import 'package:wrapp/features/card/card_cubit.dart';
import 'package:wrapp/features/dashboard/dashboard_cubit.dart';
import 'package:wrapp/features/dashboard/dashboard_view.dart';
import 'package:wrapp/features/settings/settings_cubit.dart';
import 'package:wrapp/models/models.dart';
import 'package:wrapp/shared/formatters.dart';
import 'package:wrapp_ui/theme.dart';
import 'package:wrapp_ui/widgets.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.onSeeAll,
    required this.onProfile,
  });
  final VoidCallback onSeeAll, onProfile;
  static const _padding = EdgeInsets.fromLTRB(
    Space.screen,
    Space.md,
    Space.screen,
    Space.screen,
  );

  @override
  Widget build(BuildContext context) => DashboardView(
    loading: const Loading(
      'Loading your account',
      child: SingleChildScrollView(padding: _padding, child: _Skeleton()),
    ),
    errorTitle: 'We could not load your account',
    ready: (context, state) => RefreshIndicator(
      onRefresh: context.read<DashboardCubit>().refresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: _padding,
        children: [
          _Header(state.data.customer, onProfile: onProfile),
          const SizedBox(height: Space.lg),
          if (state.refreshFailed) ...[
            Semantics(
              liveRegion: true,
              child: const Note(
                'Could not refresh. Showing what we had before.',
                icon: Icons.warning_amber_outlined,
              ),
            ),
            const SizedBox(height: Space.md),
          ],
          _Balance(state.data),
          const SizedBox(height: Space.lg),
          _IdentityBanner(state.data.identity),
          const SizedBox(height: Space.xs),
          _Card(state.data),
          const SizedBox(height: Space.xs),

          _Recent(state.data, onSeeAll: onSeeAll),
        ],
      ),
    ),
  );
}

class _Header extends StatelessWidget {
  const _Header(this.customer, {required this.onProfile});

  final Customer customer;
  final VoidCallback onProfile;

  @override
  Widget build(BuildContext context) {
    final hour = DateTime.now().hour;
    final greeting = hour < 12
        ? 'Good morning'
        : hour < 17
        ? 'Good afternoon'
        : 'Good evening';
    return Row(
      children: [
        Semantics(
          button: true,
          label: 'Open profile',
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onProfile,
            child: CircleAvatar(
              radius: 24,
              backgroundColor: context.colors.surfaceMuted,
              child: Text(customer.initials, style: context.text.bodyMedium),
            ),
          ),
        ),
        const SizedBox(width: Space.md),
        Expanded(
          child: MergeSemantics(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(greeting, style: context.muted),
                Text(customer.firstName, style: context.text.titleMedium),
              ],
            ),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.notifications_outlined),
          tooltip: 'Notifications',
          onPressed: () => showInfoSheet(
            context,
            title: 'Notifications',
            paragraphs: const ['You have no new notifications.'],
          ),
        ),
      ],
    );
  }
}

class _Balance extends StatelessWidget {
  const _Balance(this.data);
  final Dashboard data;

  @override
  Widget build(BuildContext context) {
    final hidden = context.select((SettingsCubit c) => c.state.balanceHidden);
    final age = DateTime.now().difference(data.updatedAt);
    return Container(
      decoration: BoxDecoration(
        color: context.colors.surfaceMuted,
        borderRadius: BorderRadius.circular(cardRadius),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(Space.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Available balance', style: context.muted),
                const SizedBox(height: Space.sm),
                Semantics(
                  label: hidden ? 'Balance hidden' : null,
                  child: Text(
                    hidden ? 'USD ••••••' : formatMoney(data.balance),
                    style: context.text.headlineLarge!.copyWith(
                      // Digits all the same width, so the amount does not jump.
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
                const SizedBox(height: Space.xs),
                Text(
                  age.inMinutes < 1
                      ? 'Updated just now'
                      : 'Updated ${formatWhen(data.updatedAt, DateTime.now())}',
                  style: context.muted,
                ),
              ],
            ),
          ),
          Positioned(
            top: 1,
            right: 2,
            child: IconButton(
              icon: Icon(
                hidden
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
              ),
              tooltip: hidden ? 'Show balance' : 'Hide balance',
              onPressed: () => context.read<SettingsCubit>().toggleBalance(),
            ),
          ),
        ],
      ),
    );
  }
}

class _Recent extends StatelessWidget {
  const _Recent(this.data, {required this.onSeeAll});

  final Dashboard data;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      SectionHeading(
        'Recent activity',
        actionLabel: 'See all',
        onAction: onSeeAll,
      ),
      if (data.activity.isEmpty)
        const StateView(
          icon: Icons.list_alt_outlined,
          title: 'No activity yet',
          message: 'Money you send and receive will show here.',
        ),
      for (final item in data.activity.take(3))
        ActivityRow(item, now: data.updatedAt),
    ],
  );
}

class _IdentityBanner extends StatelessWidget {
  const _IdentityBanner(this.status);
  final IdentityStatus status;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    // A record: each status gives an icon and a sentence.
    final (icon, message) = switch (status) {
      IdentityStatus.notStarted => (
        Icons.shield_outlined,
        'Verify your identity to unlock your card',
      ),
      IdentityStatus.inReview => (
        Icons.info_outline,
        'We are checking your details',
      ),
      IdentityStatus.verified => (Icons.check, 'Your identity is verified'),
    };

    return DashedBox(
      child: Padding(
        padding: const EdgeInsets.only(left: Space.md, top: 1, bottom: 1),
        child: Row(
          children: [
            Icon(icon, color: c.primary, size: 20),
            const SizedBox(width: Space.sm),
            Expanded(child: Text(message, style: context.text.bodySmall)),
            if (status == IdentityStatus.notStarted)
              TextButton(
                onPressed: () => showInfoSheet(
                  context,
                  title: 'Not in this version',
                  paragraphs: const ['Identity checks are not built yet.'],
                ),
                child: const Text('Start'),
              ),
          ],
        ),
      ),
    );
  }
}

class _Skeleton extends StatelessWidget {
  const _Skeleton();

  @override
  Widget build(BuildContext context) => const Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Skeleton(height: 48, width: 48, radius: 24),
          SizedBox(width: Space.lg),
          Skeleton(height: 36, width: 140),
        ],
      ),
      SizedBox(height: Space.xl),
      Skeleton(height: 140, radius: cardRadius),
      SizedBox(height: Space.lg),
      Skeleton(height: 64, radius: cardRadius),
      SizedBox(height: Space.xl),
      Skeleton(height: 88, radius: cardRadius),
      SizedBox(height: Space.xl),
      Skeleton(height: 48),
      SizedBox(height: Space.md),
      Skeleton(height: 48),
    ],
  );
}

class _Card extends StatelessWidget {
  const _Card(this.data);
  final Dashboard data;

  @override
  Widget build(BuildContext context) {
    final status = context.watch<CardCubit>().state;
    return Column(
      children: [
        const SectionHeading('Your card'),
        CardTile(
          title: data.card.name,
          subtitle: '•••• ${data.card.last4}',
          status: status.frozen
              ? const StatusChip('Frozen', tone: Tone.warning)
              : status.inWallet
              ? const StatusChip('In wallet', tone: Tone.success)
              : const StatusChip('Not in wallet'),
        ),
      ],
    );
  }
}
