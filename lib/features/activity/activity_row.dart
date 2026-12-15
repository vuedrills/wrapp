import 'package:flutter/material.dart';
import 'package:wrapp/models/models.dart';
import 'package:wrapp/shared/formatters.dart';
import 'package:wrapp_ui/wrapp_ui.dart';

Tone toneFor(ActivityStatus status) => switch (status) {
  ActivityStatus.paid => Tone.success,
  ActivityStatus.pending => Tone.warning,
  ActivityStatus.failed => Tone.error,
  ActivityStatus.cancelled => Tone.neutral,
};

class ActivityRow extends StatelessWidget {
  const ActivityRow(this.item, {super.key, required this.now});

  final ActivityItem item;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final stacked = largeText(context);
    final amount = Text(
      formatMoney(item.amount),
      style: context.text.bodyMedium!.copyWith(
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    );
    final chip = StatusChip(item.status.label, tone: toneFor(item.status));
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Space.sm),
      child: MergeSemantics(
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: context.colors.surfaceMuted,
              child: Text(initialsOf(item.name), style: context.muted),
            ),
            const SizedBox(width: Space.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.bodyMedium,
                  ),
                  Text(
                    formatWhen(item.at, now),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.muted,
                  ),
                  if (stacked) ...[amount, chip],
                ],
              ),
            ),
            if (!stacked)
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  amount,
                  const SizedBox(height: Space.xs),
                  chip,
                ],
              ),
          ],
        ),
      ),
    );
  }
}
