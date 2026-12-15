library;

import 'package:flutter/material.dart';
import 'package:wrapp_ui/theme.dart';

class Panel extends StatelessWidget {
  const Panel({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(Space.lg),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(cardRadius),
      ),
      child: child,
    );
  }
}

Future<void> showInfoSheet(
  BuildContext context, {
  required String title,
  required List<String> paragraphs,
}) => showModalBottomSheet<void>(
  context: context,
  useSafeArea: true,

  isScrollControlled: true,
  builder: (context) => SingleChildScrollView(
    padding: const EdgeInsets.all(Space.screen),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(title, style: context.text.titleLarge),
        ),
        for (final p in paragraphs) ...[
          const SizedBox(height: Space.md),
          Text(p, style: context.text.bodyMedium),
        ],
        const SizedBox(height: Space.xl),

        const SizedBox(height: Space.xl),
        FilledButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Done'),
        ),
      ],
    ),
  ),
);

enum Tone { success, warning, error, neutral }

(Color, Color) toneColors(AppColors c, Tone tone) => switch (tone) {
  Tone.success => (c.success, c.successBackground),
  Tone.warning => (c.warning, c.warningBackground),
  Tone.error => (c.warning, c.warningBackground),
  Tone.neutral => (c.textSecondary, c.surfaceMuted),
};

bool largeText(BuildContext context) =>
    MediaQuery.textScalerOf(context).scale(10) > 13;

class StateView extends StatelessWidget {
  const StateView({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
    this.tone = Tone.neutral,
  });

  final IconData icon;
  final String title, message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Tone tone;

  @override
  Widget build(BuildContext context) {
    final (color, _) = toneColors(context.colors, tone);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Space.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 48),
          const SizedBox(height: Space.lg),
          Semantics(
            header: true,
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: context.text.titleLarge,
            ),
          ),
          const SizedBox(height: Space.sm),
          Text(
            message,
            textAlign: TextAlign.center,
            style: context.text.bodyMedium!.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
          if (actionLabel != null) ...[
            const SizedBox(height: Space.xl),
            FilledButton(onPressed: onAction, child: Text(actionLabel!)),
          ],
        ],
      ),
    );
  }
}

class Note extends StatelessWidget {
  const Note(this.text, {super.key, this.icon = Icons.info_outline});
  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Icon(icon, color: context.colors.textSecondary, size: 20),
      const SizedBox(width: Space.sm),
      Expanded(child: Text(text, style: context.muted)),
    ],
  );
}

class StatusChip extends StatelessWidget {
  const StatusChip(this.label, {super.key, this.tone = Tone.neutral});
  final String label;
  final Tone tone;

  @override
  Widget build(BuildContext context) {
    final (text, background) = toneColors(context.colors, tone);
    return DecoratedBox(
      decoration: ShapeDecoration(
        color: background,
        shape: const StadiumBorder(),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: Space.md,
          vertical: Space.xs,
        ),
        child: Text(
          label,
          style: context.text.bodySmall!.copyWith(
            color: text,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class SectionHeading extends StatelessWidget {
  const SectionHeading(
    this.title, {
    super.key,
    this.actionLabel,
    this.onAction,
  });
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Semantics(
          header: true,
          child: Text(title, style: context.text.titleMedium),
        ),
      ),
      if (actionLabel != null)
        TextButton(onPressed: onAction, child: Text(actionLabel!)),
    ],
  );
}

class DashedBox extends StatelessWidget {
  const DashedBox({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(painter: _DashPainter(context.colors.border), child: child);
}

class _DashPainter extends CustomPainter {
  _DashPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final box = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(cardRadius),
    );
    final pen = Paint()
      ..color = color
      ..style = PaintingStyle.stroke;
    // Draw 4 px of the outline, skip 3, and repeat all the way round.
    for (final side in (Path()..addRRect(box)).computeMetrics()) {
      for (var at = 0.0; at < side.length; at += 7) {
        canvas.drawPath(side.extractPath(at, at + 4), pen);
      }
    }
  }

  @override
  bool shouldRepaint(_DashPainter old) => old.color != color;
}

class Skeleton extends StatelessWidget {
  const Skeleton({
    super.key,
    required this.height,
    this.width,
    this.radius = 8,
  });

  final double height;
  final double? width;
  final double radius;

  @override
  Widget build(BuildContext context) => Container(
    height: height,
    width: width,
    decoration: BoxDecoration(
      color: context.colors.surfaceMuted,
      borderRadius: BorderRadius.circular(radius),
    ),
  );
}

class Loading extends StatelessWidget {
  const Loading(this.label, {super.key, required this.child});
  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) => Semantics(
    label: label,
    liveRegion: true,
    child: ExcludeSemantics(child: child),
  );
}

class CardTile extends StatelessWidget {
  const CardTile({
    super.key,
    required this.title,
    required this.subtitle,
    this.status,
    this.onTap,
  });

  final String title, subtitle;
  final Widget? status;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final stacked = largeText(context);
    return Material(
      color: context.colors.surface,
      borderRadius: BorderRadius.circular(cardRadius),
      child: InkWell(
        borderRadius: BorderRadius.circular(cardRadius),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(Space.lg),
          child: Row(
            children: [
              ExcludeSemantics(
                child: Container(
                  width: 64,
                  height: 40,
                  decoration: BoxDecoration(
                    color: context.colors.cardFace,
                    borderRadius: BorderRadius.circular(Space.sm),
                  ),
                ),
              ),
              const SizedBox(width: Space.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: context.text.bodyLarge),
                    Text(subtitle, style: context.muted),
                    if (stacked && status != null) ...[
                      const SizedBox(height: Space.sm),
                      status!,
                    ],
                  ],
                ),
              ),
              if (!stacked && status != null) status!,
            ],
          ),
        ),
      ),
    );
  }
}
