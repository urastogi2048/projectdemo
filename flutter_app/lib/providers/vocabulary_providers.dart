import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/word_model.dart';
import 'service_providers.dart';

// Available
final availableWordsProvider = FutureProvider<List<Word>>((ref) {
  final repository = ref.watch(vocabularyRepositoryProvider);
  return repository.getAvailableWords();
});

// Saved
final savedWordsProvider =
    AsyncNotifierProvider<SavedWordsNotifier, List<Word>>(
  SavedWordsNotifier.new,
);

class SavedWordsNotifier extends AsyncNotifier<List<Word>> {
  @override
  FutureOr<List<Word>> build() {
    return ref.watch(vocabularyRepositoryProvider).getSavedWords();
  }

  // Save
  Future<void> saveWord(Word word) async {
    final repository = ref.read(vocabularyRepositoryProvider);
    await repository.saveWord(word);
    state = AsyncValue.data(await repository.getSavedWords());
  }
}

// Exists
final wordExistsProvider =
    FutureProvider.family<bool, String>((ref, word) {
  final repository = ref.watch(vocabularyRepositoryProvider);
  return repository.exists(word);
});
