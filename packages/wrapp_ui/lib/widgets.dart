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
