import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/word_model.dart';
import '../../providers/vocabulary_providers.dart';
import 'widgets/add_word_bottom_sheet.dart';
import 'widgets/empty_state_widget.dart';
import 'widgets/error_state_widget.dart';
import 'widgets/word_card.dart';

/// Main screen showing the user's saved vocabulary words.
///
/// Handles loading, empty, error, and success states with
/// [AnimatedSwitcher] transitions and pull-to-refresh.
class VocabularyScreen extends ConsumerWidget {
  const VocabularyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final savedWordsAsync = ref.watch(savedWordsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Vocabulary'),
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: savedWordsAsync.when(
          loading: () => const Center(
            key: ValueKey('loading'),
            child: CircularProgressIndicator(),
          ),
          error: (error, _) => ErrorStateWidget(
            key: const ValueKey('error'),
            message: error.toString(),
            onRetry: () => ref.invalidate(savedWordsProvider),
          ),
          data: (words) => words.isEmpty
              ? EmptyStateWidget(
                  key: const ValueKey('empty'),
                  onAddWord: () => _openAddWordSheet(context),
                )
              : _WordsList(
                  key: const ValueKey('success'),
                  words: words,
                ),
        ),
      ),
      floatingActionButton:
          (savedWordsAsync.value?.isNotEmpty ?? false)
              ? FloatingActionButton.extended(
                  onPressed: () => _openAddWordSheet(context),
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('Add Word'),
                )
              : null,
    );
  }

  void _openAddWordSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetContext) => ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.85,
        ),
        child: const AddWordBottomSheet(),
      ),
    );
  }
}

// ── Success state: pull-to-refresh word list ────────────────────────────────

class _WordsList extends ConsumerWidget {
  const _WordsList({required this.words, super.key});

  final List<Word> words;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(savedWordsProvider);
        await ref.read(savedWordsProvider.future);
      },
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(top: 8, bottom: 88),
        itemCount: words.length,
        itemBuilder: (context, index) => WordCard(word: words[index]),
      ),
    );
  }
}
