class AppConfig {
  const AppConfig({required this.baseUrl});

  final String baseUrl;

  factory AppConfig.fromEnvironment(Map<String, String> environment) {
    final baseUrl = environment['BASE_URL']?.trim();

    if (baseUrl == null || baseUrl.isEmpty) {
      throw const FormatException('Missing BASE_URL in the .env file.');
    }

    return AppConfig(baseUrl: baseUrl);
  }
}
