import '../../models/word_model.dart';

/// Abstract contract for vocabulary data operations.
///
/// Implementations may combine remote API + local Firestore or
/// swap in mocks for testing.
abstract class VocabularyRepository {
  /// Fetches all available words from the remote API.
  Future<List<Word>> getAvailableWords();

  /// Retrieves all words the user has saved locally (Firestore).
  Future<List<Word>> getSavedWords();

  /// Saves a [word] to the user's vocabulary (Firestore).
  Future<void> saveWord(Word word);

  /// Returns `true` if [word] is already saved.
  Future<bool> exists(String word);
}
