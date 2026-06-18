/// Centralised API constants for the LingoBreeze app.
///
/// All endpoint paths and configuration values live here
/// so nothing is hardcoded across the codebase.
class ApiConstants {
  const ApiConstants._();

  /// Base URL of the Node.js backend (hosted on Render).
  static const String baseUrl = 'https://projectdemo-4407.onrender.com';

  /// GET /words – retrieves all available vocabulary words.
  static const String wordsEndpoint = '/words';

  /// Default connect timeout in milliseconds.
  static const int connectTimeoutMs = 15000;

  /// Default receive timeout in milliseconds.
  static const int receiveTimeoutMs = 15000;
}
