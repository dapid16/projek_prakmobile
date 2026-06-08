import 'package:get/get.dart';

import 'package:jogjasplorasi/core/errors/app_error.dart';
import 'package:jogjasplorasi/core/services/location_service.dart';
import 'package:jogjasplorasi/data/models/destination.dart';
import 'package:jogjasplorasi/data/services/destination_service.dart';
import 'package:jogjasplorasi/data/services/weather_remote_datasource.dart';
import 'package:jogjasplorasi/ui/controllers/favorite_controller.dart';

class DestinationDetailController extends GetxController {
  DestinationDetailController(
    this._destinationService,
    this._favoriteController,
    this._locationService,
    this._weatherRemoteDataSource,
  );

  final DestinationService _destinationService;
  final FavoriteController _favoriteController;
  final LocationService _locationService;
  final WeatherRemoteDataSource _weatherRemoteDataSource;

  final isLoading = false.obs;
  final isRefreshing = false.obs;
  final errorMessage = ''.obs;
  final destination = Rxn<DestinationModel>();
  final similarDestinations = <DestinationModel>[].obs;
  final distanceLabel = 'Menghitung jarak...'.obs;
  final isMapOpening = false.obs;
  final currentWeather = Rxn<WeatherModel>();

  String? _currentIdOrSlug;

  bool get isFavorite {
    final current = destination.value;
    if (current == null) return false;
    return _favoriteController.isDestinationFavorite(current);
  }

  Future<void> loadDestination(String idOrSlug) async {
    if (isLoading.value && _currentIdOrSlug == idOrSlug) return;

    _currentIdOrSlug = idOrSlug;
    isLoading.value = true;
    clearError();

    final cached = _destinationService.getCachedDestination(idOrSlug);
    if (cached != null) {
      final cachedDestination = _withFavoriteState(cached);
      destination.value = cachedDestination;
      similarDestinations.assignAll(
        _destinationService.cachedSimilar(cachedDestination),
      );
      distanceLabel.value = 'Menghitung jarak...';
      currentWeather.value = null;
    }

    try {
      final loaded =
          await _destinationService.getDestinationByIdOrSlug(idOrSlug);
      if (loaded == null) {
        throw const AppException('Destinasi tidak ditemukan.');
      }

      destination.value = _withFavoriteState(loaded);
      await Future.wait<void>([
        loadSimilarDestinations(),
        _loadDistanceLabel(),
        _loadWeather(),
      ]);
    } catch (error) {
      if (destination.value == null) {
        errorMessage.value = humanizeError(error);
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshDestination() async {
    final idOrSlug = _currentIdOrSlug;
    if (idOrSlug == null || isRefreshing.value) return;

    isRefreshing.value = true;
    try {
      await loadDestination(idOrSlug);
    } finally {
      isRefreshing.value = false;
    }
  }

  Future<void> loadSimilarDestinations() async {
    final current = destination.value;
    if (current == null) return;

    final cached = _destinationService.cachedSimilar(current);
    if (cached.isNotEmpty) {
      similarDestinations.assignAll(cached);
    }

    final similar = await _destinationService.similarDestinations(current);
    similarDestinations.assignAll(similar);
  }

  Future<bool> toggleFavorite() async {
    final current = destination.value;
    if (current == null) return false;

    final isNowFavorite = await _favoriteController.toggleFavorite(
      _favoriteController.favoriteKey(current),
    );
    await _favoriteController.refreshFavorites();
    destination.value = current.copyWith(isFavorite: isNowFavorite);
    return isNowFavorite;
  }

  Future<bool> openMap() async {
    final current = destination.value;
    if (current == null || isMapOpening.value) return false;

    isMapOpening.value = true;
    try {
      return await _locationService.openDestinationMap(current);
    } finally {
      isMapOpening.value = false;
    }
  }

  Future<bool> openNavigation() {
    return openMap();
  }

  void clearError() {
    errorMessage.value = '';
  }

  DestinationModel _withFavoriteState(DestinationModel value) {
    return value.copyWith(
      isFavorite: _favoriteController.isDestinationFavorite(value),
    );
  }

  Future<void> _loadDistanceLabel() async {
    final current = destination.value;
    if (current == null) return;

    distanceLabel.value = 'Menghitung jarak...';
    final position = await _locationService.getCurrentPositionOrNull();
    if (position == null) {
      distanceLabel.value = 'Lokasi belum aktif';
      return;
    }

    final meters = _locationService.distanceInMeters(
      fromLat: position.latitude,
      fromLon: position.longitude,
      toLat: current.latitude,
      toLon: current.longitude,
    );
    distanceLabel.value = _locationService.formatDistance(meters);
  }

  Future<void> _loadWeather() async {
    final current = destination.value;
    if (current == null) return;

    currentWeather.value = null;
    try {
      currentWeather.value = await _weatherRemoteDataSource.fetchWeather(
        lat: current.latitude,
        lon: current.longitude,
      );
    } catch (_) {
      currentWeather.value = null;
    }
  }
}
