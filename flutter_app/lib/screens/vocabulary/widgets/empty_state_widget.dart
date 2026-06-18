import 'package:flutter/material.dart';

/// Displayed when the user has no saved vocabulary words.
class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({
    required this.onAddWord,
    super.key,
  });

  final VoidCallback onAddWord;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon circle
            Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.menu_book_rounded,
                size: 56,
                color: colorScheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(height: 28),

            // Headline
            Text(
              "You haven't saved any\nwords yet.",
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 8),

            // Sub-text
            Text(
              'Start building your vocabulary by\nadding your first word.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 32),

            // CTA button
            FilledButton.icon(
              onPressed: onAddWord,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Add Your First Word'),
            ),
          ],
        ),
      ),
    );
  }
}
