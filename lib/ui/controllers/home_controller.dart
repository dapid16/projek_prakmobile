import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';

import 'package:jogjasplorasi/core/errors/app_error.dart';
import 'package:jogjasplorasi/core/services/location_service.dart';
import 'package:jogjasplorasi/data/models/destination.dart';
import 'package:jogjasplorasi/data/services/auth_service.dart';
import 'package:jogjasplorasi/data/services/destination_service.dart';
import 'package:jogjasplorasi/data/services/weather_remote_datasource.dart';

class HomeController extends GetxController {
  HomeController(
    this._destinationService,
    this._weatherRemoteDataSource,
    this._locationService,
    this._authService,
  );

  final DestinationService _destinationService;
  final WeatherRemoteDataSource _weatherRemoteDataSource;
  final LocationService _locationService;
  final AuthService _authService;

  final isLoading = false.obs;
  final isRefreshing = false.obs;
  final errorMessage = ''.obs;
  final featuredDestinations = <DestinationModel>[].obs;
  final popularDestinations = <DestinationModel>[].obs;
  final recommendedDestinations = <DestinationModel>[].obs;
  final nearbyDestinations = <DestinationModel>[].obs;
  final distanceLabels = <String, String>{}.obs;
  final currentWeather = Rxn<WeatherModel>();
  final greetingName = 'Pelancong'.obs;

  @override
  void onInit() {
    super.onInit();
    loadHomeData();
  }

  Future<void> loadHomeData() async {
    if (isLoading.value) return;

    isLoading.value = true;
    clearError();
    try {
      await Future.wait<void>([
        loadGreeting(),
        loadDestinations(),
        loadWeather(),
      ]);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshHomeData() async {
    if (isRefreshing.value) return;

    isRefreshing.value = true;
    clearError();
    try {
      await Future.wait<void>([
        loadGreeting(),
        loadDestinations(),
        loadWeather(),
      ]);
    } finally {
      isRefreshing.value = false;
    }
  }

  Future<void> loadGreeting() async {
    final user = await _authService.getCurrentUser();
    final name = user?.name.trim();
    greetingName.value = name == null || name.isEmpty
        ? 'Pelancong'
        : name.split(RegExp(r'\s+')).first;
  }

  Future<void> loadDestinations() async {
    try {
      final allDestinations = await _destinationService.getAllDestinations();
      final popular = await _destinationService.getPopularDestinations();
      final recommended =
          await _destinationService.getRecommendedDestinations();
      final position = await _locationService.getCurrentPositionOrNull();
      final nearby = position == null
          ? allDestinations.take(3).toList()
          : _locationService
              .sortByDistance(
                destinations: allDestinations,
                userLat: position.latitude,
                userLon: position.longitude,
              )
              .take(3)
              .toList();

      featuredDestinations.assignAll(allDestinations.take(3));
      popularDestinations.assignAll(popular);
      recommendedDestinations.assignAll(recommended);
      nearbyDestinations.assignAll(nearby);
      _updateDistanceLabels(nearby, position);
    } catch (error) {
      errorMessage.value = humanizeError(error);
    }
  }

  Future<void> loadWeather() async {
    try {
      final position =
          await _locationService.getCurrentPositionOrJogjaFallback();
      currentWeather.value = await _weatherRemoteDataSource.fetchWeather(
        lat: position.latitude,
        lon: position.longitude,
      );
    } catch (_) {
      currentWeather.value = null;
    }
  }

  void clearError() {
    errorMessage.value = '';
  }

  void _updateDistanceLabels(
    List<DestinationModel> destinations,
    Position? position,
  ) {
    final labels = <String, String>{};
    for (final destination in destinations) {
      if (position == null) {
        labels[destination.id] = 'Lokasi belum aktif';
        continue;
      }

      final meters = _locationService.distanceInMeters(
        fromLat: position.latitude,
        fromLon: position.longitude,
        toLat: destination.latitude,
        toLon: destination.longitude,
      );
      labels[destination.id] = _locationService.formatDistance(meters);
    }
    distanceLabels.assignAll(labels);
  }
}
