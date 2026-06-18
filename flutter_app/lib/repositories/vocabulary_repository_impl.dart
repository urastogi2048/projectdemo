import '../../models/word_model.dart';
import '../../services/api_service.dart';
import '../../services/firebase_service.dart';
import 'vocabulary_repository.dart';

/// Concrete implementation of [VocabularyRepository].
///
/// Delegates remote word fetching to [ApiService] and
/// local persistence to [FirestoreService].
class VocabularyRepositoryImpl implements VocabularyRepository {
  const VocabularyRepositoryImpl({
    required ApiService apiService,
    required FirestoreService firestoreService,
  })  : _apiService = apiService,
        _firestoreService = firestoreService;

  final ApiService _apiService;
  final FirestoreService _firestoreService;

  @override
  Future<List<Word>> getAvailableWords() => _apiService.fetchWords();

  @override
  Future<List<Word>> getSavedWords() => _firestoreService.getSavedWords();

  @override
  Future<void> saveWord(Word word) => _firestoreService.saveWord(word);

  @override
  Future<bool> exists(String word) => _firestoreService.exists(word);
}
