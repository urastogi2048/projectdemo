/// Centralised API constants for the LingoBreeze app.
///
/// All endpoint paths and configuration values live here
/// so nothing is hardcoded across the codebase.
class ApiConstants {
  const ApiConstants._();

  /// Base URL of the Node.js backend.
  ///
  /// For Android emulator use `http://10.0.2.2:3000`.
  /// For iOS simulator or physical device use your machine's LAN IP.
  static const String baseUrl = 'http://10.0.2.2:3000';

  /// GET /words – retrieves all available vocabulary words.
  static const String wordsEndpoint = '/words';

  /// Default connect timeout in milliseconds.
  static const int connectTimeoutMs = 15000;

  /// Default receive timeout in milliseconds.
  static const int receiveTimeoutMs = 15000;
}
