import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:jogjasplorasi/core/services/notification_service.dart';
import 'package:jogjasplorasi/core/services/location_service.dart';
import 'package:jogjasplorasi/data/services/ai_guide_service.dart';
import 'package:jogjasplorasi/data/services/auth_service.dart';
import 'package:jogjasplorasi/data/services/currency_remote_datasource.dart';
import 'package:jogjasplorasi/data/services/destination_service.dart';
import 'package:jogjasplorasi/data/services/favorite_service.dart';
import 'package:jogjasplorasi/data/services/feedback_service.dart';
import 'package:jogjasplorasi/data/services/profile_service.dart';
import 'package:jogjasplorasi/data/services/quiz_service.dart';
import 'package:jogjasplorasi/data/services/weather_remote_datasource.dart';
import 'package:jogjasplorasi/database/auth_local_storage.dart';
import 'package:jogjasplorasi/database/favorite_local_storage.dart';
import 'package:jogjasplorasi/database/feedback_local_storage.dart';
import 'package:jogjasplorasi/database/profile_local_storage.dart';
import 'package:jogjasplorasi/database/quiz_local_storage.dart';
import 'package:jogjasplorasi/ui/controllers/auth_controller.dart';
import 'package:jogjasplorasi/ui/controllers/app_theme_controller.dart';
import 'package:jogjasplorasi/ui/controllers/converter_controller.dart';
import 'package:jogjasplorasi/ui/controllers/destination_detail_controller.dart';
import 'package:jogjasplorasi/ui/controllers/explore_controller.dart';
import 'package:jogjasplorasi/ui/controllers/favorite_controller.dart';
import 'package:jogjasplorasi/ui/controllers/feedback_controller.dart';
import 'package:jogjasplorasi/ui/controllers/global_sensor_controller.dart';
import 'package:jogjasplorasi/ui/controllers/guide_controller.dart';
import 'package:jogjasplorasi/ui/controllers/home_controller.dart';
import 'package:jogjasplorasi/ui/controllers/profile_controller.dart';
import 'package:jogjasplorasi/ui/controllers/quiz_controller.dart';
import 'package:jogjasplorasi/ui/controllers/sensor_controller.dart';

Future<void> setupGetXDependencies() async {
  final prefs = await SharedPreferences.getInstance();

  _put<SharedPreferences>(prefs);
  _put<Dio>(Dio());
  _put<FlutterSecureStorage>(const FlutterSecureStorage());
  _put<LocalAuthentication>(LocalAuthentication());
  _put<LocationService>(const LocationService());
  _put<NotificationService>(NotificationService());

  _lazyPut<AuthLocalStorage>(() => AuthLocalStorage());
  _lazyPut<FavoriteLocalStorage>(() => FavoriteLocalStorage());
  _lazyPut<FeedbackLocalStorage>(() => FeedbackLocalStorage());
  _lazyPut<ProfileLocalStorage>(() => ProfileLocalStorage());
  _lazyPut<QuizLocalStorage>(() => QuizLocalStorage());

  _lazyPut<AuthService>(
    () => AuthService(
      localStorage: Get.find<AuthLocalStorage>(),
      secureStorage: Get.find<FlutterSecureStorage>(),
      prefs: Get.find<SharedPreferences>(),
    ),
  );
  _lazyPut<DestinationService>(
    () => DestinationService(
      authLocalStorage: Get.find<AuthLocalStorage>(),
      favoriteLocalStorage: Get.find<FavoriteLocalStorage>(),
    ),
  );
  _lazyPut<ProfileService>(
    () => ProfileService(
      authService: Get.find<AuthService>(),
      authLocalStorage: Get.find<AuthLocalStorage>(),
      profileLocalStorage: Get.find<ProfileLocalStorage>(),
    ),
  );
  _lazyPut<FavoriteService>(
    () => FavoriteService(
      favoriteLocalStorage: Get.find<FavoriteLocalStorage>(),
      authLocalStorage: Get.find<AuthLocalStorage>(),
      destinationService: Get.find<DestinationService>(),
    ),
  );
  _lazyPut<FeedbackService>(
    () => FeedbackService(
      feedbackLocalStorage: Get.find<FeedbackLocalStorage>(),
      authLocalStorage: Get.find<AuthLocalStorage>(),
      prefs: Get.find<SharedPreferences>(),
    ),
  );
  _lazyPut<QuizService>(
    () => QuizService(localStorage: Get.find<QuizLocalStorage>()),
  );
  _lazyPut<WeatherRemoteDataSource>(
    () => WeatherRemoteDataSource(
      dio: Get.find<Dio>(),
      prefs: Get.find<SharedPreferences>(),
    ),
  );
  _lazyPut<CurrencyRemoteDataSource>(
    () => CurrencyRemoteDataSource(
      dio: Get.find<Dio>(),
      prefs: Get.find<SharedPreferences>(),
    ),
  );
  _lazyPut<AiGuideService>(
    () => AiGuideService(
      dio: Dio(),
      destinationService: Get.find<DestinationService>(),
      authLocalStorage: Get.find<AuthLocalStorage>(),
    ),
  );

  _lazyPut<ConverterController>(() => ConverterController());
  if (!Get.isRegistered<AuthController>()) {
    Get.lazyPut<AuthController>(
      () => AuthController(
        Get.find<AuthService>(),
        Get.find<LocalAuthentication>(),
      ),
      fenix: true,
    );
  }
  if (!Get.isRegistered<FavoriteController>()) {
    Get.lazyPut<FavoriteController>(
      () => FavoriteController(Get.find<FavoriteService>()),
      fenix: true,
    );
  }
  if (!Get.isRegistered<FeedbackController>()) {
    Get.lazyPut<FeedbackController>(
      () => FeedbackController(Get.find<FeedbackService>()),
      fenix: true,
    );
  }
  if (!Get.isRegistered<ProfileController>()) {
    Get.lazyPut<ProfileController>(
      () => ProfileController(
        Get.find<ProfileService>(),
        Get.find<AuthService>(),
      ),
      fenix: true,
    );
  }
  if (!Get.isRegistered<HomeController>()) {
    Get.lazyPut<HomeController>(
      () => HomeController(
        Get.find<DestinationService>(),
        Get.find<WeatherRemoteDataSource>(),
        Get.find<LocationService>(),
        Get.find<AuthService>(),
      ),
      fenix: true,
    );
  }
  if (!Get.isRegistered<ExploreController>()) {
    Get.lazyPut<ExploreController>(
      () => ExploreController(
        Get.find<DestinationService>(),
        Get.find<LocationService>(),
      ),
      fenix: true,
    );
  }
  if (!Get.isRegistered<DestinationDetailController>()) {
    Get.lazyPut<DestinationDetailController>(
      () => DestinationDetailController(
        Get.find<DestinationService>(),
        Get.find<FavoriteController>(),
        Get.find<LocationService>(),
        Get.find<WeatherRemoteDataSource>(),
      ),
      fenix: true,
    );
  }
  if (!Get.isRegistered<QuizController>()) {
    Get.lazyPut<QuizController>(
      () => QuizController(Get.find<QuizService>()),
      fenix: true,
    );
  }
  if (!Get.isRegistered<GuideController>()) {
    Get.lazyPut<GuideController>(
      () => GuideController(Get.find<AiGuideService>()),
      fenix: true,
    );
  }
  if (!Get.isRegistered<SensorController>()) {
    Get.lazyPut<SensorController>(
      () => SensorController(),
      fenix: true,
    );
  }
  if (!Get.isRegistered<GlobalSensorController>()) {
    Get.lazyPut<GlobalSensorController>(
      () => GlobalSensorController(),
      fenix: true,
    );
  }
  if (!Get.isRegistered<AppThemeController>()) {
    Get.lazyPut<AppThemeController>(
      () => AppThemeController(Get.find<SharedPreferences>()),
      fenix: true,
    );
  }
}

void _put<T extends Object>(T dependency) {
  if (Get.isRegistered<T>()) return;
  Get.put<T>(dependency, permanent: true);
}

void _lazyPut<T extends Object>(T Function() builder) {
  if (Get.isRegistered<T>()) return;
  Get.lazyPut<T>(builder, fenix: true);
}
