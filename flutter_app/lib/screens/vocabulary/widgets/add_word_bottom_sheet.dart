import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../models/word_model.dart';
import '../../../providers/vocabulary_providers.dart';

/// Modal bottom sheet that lets users pick words from the API and save them.
///
/// Features search, duplicate prevention, and inline feedback.
class AddWordBottomSheet extends ConsumerStatefulWidget {
  const AddWordBottomSheet({super.key});

  @override
  ConsumerState<AddWordBottomSheet> createState() =>
      _AddWordBottomSheetState();
}

class _AddWordBottomSheetState extends ConsumerState<AddWordBottomSheet> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  /// Words saved during this session (optimistic local tracking).
  final Set<String> _recentlySaved = {};

  /// Words currently being written to Firestore.
  final Set<String> _savingInProgress = {};

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // ── Build ────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final availableWordsAsync = ref.watch(availableWordsProvider);
    final savedWordsAsync = ref.watch(savedWordsProvider);

    // Merge persisted saved words with optimistic local saves.
    final savedWordNames = <String>{
      ..._recentlySaved,
      ...?savedWordsAsync.value?.map((w) => w.word),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Title ──
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            'Add New Word',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            'Choose from available words to save to your vocabulary',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(height: 20),

        // ── Search bar ──
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _searchQuery = value),
            decoration: InputDecoration(
              hintText: 'Search words…',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear_rounded),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _searchQuery = '');
                      },
                    )
                  : null,
            ),
          ),
        ),
        const SizedBox(height: 16),

        // ── Word list ──
        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: availableWordsAsync.when(
              loading: () => const Center(
                key: ValueKey('sheet-loading'),
                child: CircularProgressIndicator(),
              ),
              error: (error, _) => _ErrorContent(
                key: const ValueKey('sheet-error'),
                onRetry: () => ref.invalidate(availableWordsProvider),
              ),
              data: (words) => _buildWordList(
                theme,
                colorScheme,
                words,
                savedWordNames,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ── Word list ────────────────────────────────────────────────────────────

  Widget _buildWordList(
    ThemeData theme,
    ColorScheme colorScheme,
    List<Word> words,
    Set<String> savedWordNames,
  ) {
    final query = _searchQuery.toLowerCase().trim();
    final filtered = query.isEmpty
        ? words
        : words.where((w) {
            return w.word.toLowerCase().contains(query) ||
                w.meaning.toLowerCase().contains(query) ||
                w.translation.toLowerCase().contains(query);
          }).toList();

    if (filtered.isEmpty) {
      return Center(
        key: const ValueKey('sheet-no-results'),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 48,
              color: colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 12),
            Text(
              'No matching words found',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      key: const ValueKey('sheet-list'),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        final word = filtered[index];
        final isSaved = savedWordNames.contains(word.word);
        final isSaving = _savingInProgress.contains(word.word);

        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            leading: CircleAvatar(
              backgroundColor: isSaved
                  ? colorScheme.secondaryContainer
                  : colorScheme.primaryContainer,
              child: Text(
                word.word.isNotEmpty ? word.word[0].toUpperCase() : '?',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: isSaved
                      ? colorScheme.onSecondaryContainer
                      : colorScheme.onPrimaryContainer,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            title: Text(
              word.word,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(
                  word.meaning,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                Text(
                  word.translation,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.primary,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
            trailing: _buildTrailingAction(
              colorScheme,
              word,
              isSaved: isSaved,
              isSaving: isSaving,
            ),
          ),
        );
      },
    );
  }

  // ── Trailing save button / saved badge ───────────────────────────────────

  Widget _buildTrailingAction(
    ColorScheme colorScheme,
    Word word, {
    required bool isSaved,
    required bool isSaving,
  }) {
    if (isSaving) {
      return const SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(strokeWidth: 2),
      );
    }

    if (isSaved) {
      return Icon(
        Icons.check_circle_rounded,
        color: colorScheme.primary,
        size: 28,
      );
    }

    return FilledButton.tonal(
      onPressed: () => _saveWord(word),
      child: const Text('Save'),
    );
  }

  // ── Save logic ───────────────────────────────────────────────────────────

  Future<void> _saveWord(Word word) async {
    if (_recentlySaved.contains(word.word)) return;
    setState(() => _savingInProgress.add(word.word));

    try {
      await ref.read(savedWordsProvider.notifier).saveWord(word);

      if (!mounted) return;
      setState(() {
        _recentlySaved.add(word.word);
        _savingInProgress.remove(word.word);
      });

      _showSnackBar(
        icon: Icons.check_circle_rounded,
        message: '"${word.word}" saved to your vocabulary!',
        isError: false,
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _savingInProgress.remove(word.word));

      _showSnackBar(
        icon: Icons.error_rounded,
        message: 'Failed to save "${word.word}"',
        isError: true,
      );
    }
  }

  void _showSnackBar({
    required IconData icon,
    required String message,
    required bool isError,
  }) {
    if (!mounted) return;
    final colorScheme = Theme.of(context).colorScheme;

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(icon, color: Colors.white, size: 20),
              const SizedBox(width: 12),
              Expanded(child: Text(message)),
            ],
          ),
          backgroundColor:
              isError ? colorScheme.error : colorScheme.primary,
          duration: Duration(seconds: isError ? 3 : 2),
        ),
      );
  }
}

// ── Error content for bottom sheet ─────────────────────────────────────────

class _ErrorContent extends StatelessWidget {
  const _ErrorContent({required this.onRetry, super.key});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off_rounded, size: 48, color: colorScheme.error),
            const SizedBox(height: 16),
            Text('Failed to load words', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(
              'Check your internet connection\nand try again.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),
            OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
