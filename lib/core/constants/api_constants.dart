import 'package:jogjasplorasi/core/constants/ai_constants.dart';

abstract final class ApiConstants {
  static const authTokenKey = 'auth_token';

  static const weatherBaseUrl =
      'https://api.openweathermap.org/data/2.5/weather';

  /// ExchangeRate API v4 public endpoint.
  /// Endpoint ini tidak membutuhkan API key.
  static const currencyBaseUrl =
      'https://api.exchangerate-api.com/v4/latest/USD';

  static String get aiBaseUrl =>
      AiConstants.baseUrlForProvider(AiConstants.normalizedProvider());

  static const weatherApiKey = String.fromEnvironment(
    'WEATHER_KEY',
    defaultValue: '',
  );

  static const currencyApiKey = String.fromEnvironment(
    'CURRENCY_KEY',
    defaultValue: '',
  );

  static const aiApiKey = AiConstants.apiKey;

  static const aiModel = AiConstants.model;
}
