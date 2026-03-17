class Config {
  static final String baseUrl = _normalizedBaseUrl(
    const String.fromEnvironment(
      'SPOTO_BASE_URL',
      defaultValue: 'https://example.com/',
    ),
  );

  static String _normalizedBaseUrl(String raw) {
    final candidate = raw.trim();
    final uri = Uri.tryParse(candidate);
    if (uri == null || !uri.hasScheme || uri.scheme.toLowerCase() != 'https') {
      return 'https://example.com/';
    }
    return candidate.endsWith('/') ? candidate : '$candidate/';
  }
}
