import 'package:cloud_firestore/cloud_firestore.dart';

import '../../core/constants/firestore_constants.dart';
import '../../models/word_model.dart';

/// Service responsible for all Firestore operations on saved words.
class FirestoreService {
  FirestoreService({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  /// Reference to the `saved_words` collection.
  CollectionReference<Map<String, dynamic>> get _collection =>
      _firestore.collection(FirestoreConstants.savedWordsCollection);

  /// Retrieves all saved vocabulary words from Firestore.
  Future<List<Word>> getSavedWords() async {
    final snapshot = await _collection.get();
    return snapshot.docs
        .map(Word.fromFirestore)
        .toList(growable: false);
  }

  /// Saves a [word] to the `saved_words` collection.
  ///
  /// Uses the word text as the document ID to prevent duplicates.
  Future<void> saveWord(Word word) async {
    await _collection.doc(word.word).set(word.toFirestore());
  }

  /// Returns `true` if a document with the given [word] already exists.
  Future<bool> exists(String word) async {
    final doc = await _collection.doc(word).get();
    return doc.exists;
  }
}
