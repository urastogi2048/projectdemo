import 'package:dio/dio.dart';

import '../../core/constants/api_constants.dart';
import '../../core/network/dio_client.dart';
import '../../models/word_model.dart';

/// Service responsible for all REST API communication.
///
/// Fetches vocabulary words from the Node.js backend via Dio.
class ApiService {
  ApiService({Dio? dio}) : _dio = dio ?? DioClient.instance;

  final Dio _dio;

  /// Fetches all available vocabulary words from `GET /words`.
  ///
  /// Throws a [DioException] on network failures.
  Future<List<Word>> fetchWords() async {
    final response = await _dio.get<List<dynamic>>(
      ApiConstants.wordsEndpoint,
    );

    final data = response.data;
    if (data == null) return [];

    return data
        .cast<Map<String, dynamic>>()
        .map(Word.fromJson)
        .toList(growable: false);
  }
}
