import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/word_model.dart';
import 'service_providers.dart';

// ---------------------------------------------------------------------------
// Available Words (from API)
// ---------------------------------------------------------------------------

/// Fetches all available words from the remote API.
///
/// This is a one-shot fetch wrapped in a [FutureProvider] so
/// consumers get loading / error / data states automatically.
final availableWordsProvider = FutureProvider<List<Word>>((ref) {
  final repository = ref.watch(vocabularyRepositoryProvider);
  return repository.getAvailableWords();
});

// ---------------------------------------------------------------------------
// Saved Words (from Firestore) – managed via AsyncNotifier
// ---------------------------------------------------------------------------

/// Manages the list of saved vocabulary words (Firestore).
///
/// Exposes [saveWord] for adding new words and automatically
/// refreshes the list afterwards.
final savedWordsProvider =
    AsyncNotifierProvider<SavedWordsNotifier, List<Word>>(
  SavedWordsNotifier.new,
);

class SavedWordsNotifier extends AsyncNotifier<List<Word>> {
  @override
  FutureOr<List<Word>> build() {
    return ref.watch(vocabularyRepositoryProvider).getSavedWords();
  }

  /// Saves a [word] and refreshes the saved-words list.
  Future<void> saveWord(Word word) async {
    final repository = ref.read(vocabularyRepositoryProvider);

    // Optimistic: set loading while the write is in flight.
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await repository.saveWord(word);
      return repository.getSavedWords();
    });
  }
}

// ---------------------------------------------------------------------------
// Word Existence Check
// ---------------------------------------------------------------------------

/// Returns `true` if the given word is already saved.
///
/// Uses a [FutureProvider.family] so each word gets its own cached result
/// that can be independently invalidated.
final wordExistsProvider =
    FutureProvider.family<bool, String>((ref, word) {
  final repository = ref.watch(vocabularyRepositoryProvider);
  return repository.exists(word);
});
