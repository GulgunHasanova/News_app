class AppConstants {
  static const String appName = 'News Reader';
  static const String newsApiBaseUrl = 'https://newsapi.org/v2';
  static const String newsApiEnvKey = 'NEWS_API_KEY';
  
  // Supported countries: US, UK (gb), Turkey (tr), Russia (ru), etc.
  static const List<String> supportedCountries = ['us', 'gb', 'tr', 'ru', 'fr', 'de'];
  
  static const List<String> categories = [
    'general',
    'business',
    'technology',
    'sports',
    'health',
    'entertainment',
    'science'
  ];
}
