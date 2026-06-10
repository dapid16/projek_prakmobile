abstract final class AiConstants {
  static const provider = String.fromEnvironment(
    'AI_PROVIDER',
    defaultValue: 'groq',
  );

  static const apiKey = String.fromEnvironment(
    'AI_API_KEY',
    defaultValue: '',
  );

  static const model = String.fromEnvironment(
    'AI_MODEL',
    defaultValue: 'llama-3.3-70b-versatile',
  );

  static const geminiBaseUrl =
      'https://generativelanguage.googleapis.com/v1beta';
  static const openRouterBaseUrl = 'https://openrouter.ai/api/v1';
  static const groqBaseUrl = 'https://api.groq.com/openai/v1';

  static const defaultGeminiModel = 'gemini-2.0-flash';
  static const defaultOpenRouterModel =
      'meta-llama/llama-3.3-70b-instruct:free';
  static const defaultGroqModel = 'llama-3.1-8b-instant';

  static String normalizedProvider() {
    final value = provider.trim().toLowerCase();
    if (value == 'google' || value == 'google-gemini') return 'gemini';
    if (value == 'openrouter' || value == 'groq') return value;
    return 'gemini';
  }

  static String modelForProvider(String provider) {
    final configured = model.trim();
    if (configured.isNotEmpty) return configured;

    if (provider == 'openrouter') return defaultOpenRouterModel;
    if (provider == 'groq') return defaultGroqModel;
    return defaultGeminiModel;
  }

  static String baseUrlForProvider(String provider) {
    if (provider == 'openrouter') return openRouterBaseUrl;
    if (provider == 'groq') return groqBaseUrl;
    return geminiBaseUrl;
  }
}
