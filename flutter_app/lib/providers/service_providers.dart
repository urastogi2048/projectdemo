import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/api_service.dart';
import '../services/firebase_service.dart';
import '../repositories/vocabulary_repository.dart';
import '../repositories/vocabulary_repository_impl.dart';

// ---------------------------------------------------------------------------
// Service Providers
// ---------------------------------------------------------------------------

/// Provides a singleton [ApiService] instance.
final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService();
});

/// Provides a singleton [FirestoreService] instance.
final firestoreServiceProvider = Provider<FirestoreService>((ref) {
  return FirestoreService();
});

// ---------------------------------------------------------------------------
// Repository Provider
// ---------------------------------------------------------------------------

/// Provides the [VocabularyRepository] backed by API + Firestore services.
final vocabularyRepositoryProvider = Provider<VocabularyRepository>((ref) {
  return VocabularyRepositoryImpl(
    apiService: ref.watch(apiServiceProvider),
    firestoreService: ref.watch(firestoreServiceProvider),
  );
});
