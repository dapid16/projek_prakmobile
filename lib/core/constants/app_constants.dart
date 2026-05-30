abstract final class AppConstants {
  // ── Hive box names ──
  static const usersBox = 'users';
  static const destinationsBox = 'destinations';
  static const quizScoresBox = 'quiz_scores';
  static const quizQuestionsBox = 'quiz_questions';
  static const quizAttemptsBox = 'quiz_attempts';
  static const itinerariesBox = 'itineraries';
  static const aiConversationsBox = 'ai_conversations';
  static const feedbackBox = 'feedback';
  static const reviewsBox = 'reviews';

  // ── SharedPreferences / SecureStorage keys ──
  static const favoritesKey = 'favorites';
  static const weatherCacheKey = 'weather_cache';
  static const weatherCacheTimeKey = 'weather_cache_time';
  static const currencyCacheKey = 'currency_cache';
  static const currencyCacheTimeKey = 'currency_cache_time';
  static const quizReminderKey = 'quiz_last_played';
  static const sessionKey = 'session_token';
  static const sessionHashKey = 'session_hash';
  static const sessionUserKey = 'session_user_email';
  static const sessionExpiryKey = 'session_expiry';
  static const biometricEnabledKey = 'biometric_enabled';
  static const currentUserKey = 'current_user_email';

  /// Flag key in SharedPreferences set to `true` after first-run seeding.
  static const dbSeededKey = 'db_seeded_v1';
}
