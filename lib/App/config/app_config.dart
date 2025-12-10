class AppConfig {
  // Toggle between testing and production quiz data
  static const bool quizTestMode = false; // set to false for production API

  // Centralize API base to make it easy to change per environment
  static const String apiBaseUrl = 'http://192.168.1.4:3000';
}
