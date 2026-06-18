import 'package:cloud_firestore/cloud_firestore.dart';

/// Immutable model representing a vocabulary word.
///
/// Supports serialization to/from JSON (API) and Firestore document snapshots.
class Word {
  const Word({
    required this.word,
    required this.meaning,
    required this.translation,
  });

  final String word;
  final String meaning;
  final String translation;

  /// Creates a [Word] from a JSON map (API response).
  factory Word.fromJson(Map<String, dynamic> json) {
    return Word(
      word: json['word'] as String,
      meaning: json['meaning'] as String,
      translation: json['translation'] as String,
    );
  }

  /// Creates a [Word] from a Firestore [DocumentSnapshot].
  factory Word.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    return Word(
      word: data['word'] as String,
      meaning: data['meaning'] as String,
      translation: data['translation'] as String,
    );
  }

  /// Converts this [Word] to a JSON map for serialization.
  Map<String, dynamic> toJson() {
    return {
      'word': word,
      'meaning': meaning,
      'translation': translation,
    };
  }

  /// Converts this [Word] to a Firestore-compatible map.
  Map<String, dynamic> toFirestore() => toJson();

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Word &&
        other.word == word &&
        other.meaning == meaning &&
        other.translation == translation;
  }

  @override
  int get hashCode => Object.hash(word, meaning, translation);

  @override
  String toString() =>
      'Word(word: $word, meaning: $meaning, translation: $translation)';

  /// Creates a copy of this [Word] with optional field overrides.
  Word copyWith({
    String? word,
    String? meaning,
    String? translation,
  }) {
    return Word(
      word: word ?? this.word,
      meaning: meaning ?? this.meaning,
      translation: translation ?? this.translation,
    );
  }
}
