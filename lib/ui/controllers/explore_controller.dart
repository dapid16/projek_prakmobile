import 'dart:math' as math;

import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';

import 'package:jogjasplorasi/core/errors/app_error.dart';
import 'package:jogjasplorasi/core/services/location_service.dart';
import 'package:jogjasplorasi/data/models/destination.dart';
import 'package:jogjasplorasi/data/providers/filter_destinations_usecase.dart';
import 'package:jogjasplorasi/data/services/destination_service.dart';

class ExploreController extends GetxController {
  ExploreController(
    this._destinationService,
    this._locationService,
  );

  static const pageSize = 20;
  static const defaultCategory = '';
  static const sortCurated = 'curated';
  static const sortNearest = 'nearest';

  final DestinationService _destinationService;
  final LocationService _locationService;

  final isLoading = false.obs;
  final isRefreshing = false.obs;
  final isLocationLoading = false.obs;
  final errorMessage = ''.obs;
  final allDestinations = <DestinationModel>[].obs;
  final filteredDestinations = <DestinationModel>[].obs;
  final pagedDestinations = <DestinationModel>[].obs;
  final searchQuery = ''.obs;
  final selectedCategory = defaultCategory.obs;
  final selectedType = ''.obs;
  final selectedSort = sortNearest.obs;
  final isGridView = true.obs;
  final userLocation = Rxn<Position>();
  final distanceLabels = <String, String>{}.obs;
  final currentPage = 1.obs;
  final resetSignal = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadExploreData();
  }

  bool get sortByNearest => selectedSort.value == sortNearest;

  bool get locationActive => sortByNearest && userLocation.value != null;

  String get activeCategoryOrNull =>
      selectedCategory.value.trim().isEmpty ? '' : selectedCategory.value;

  String get categoryLabel =>
      activeCategoryOrNull.isEmpty ? 'Semua' : activeCategoryOrNull;

  String get sortLabel => sortByNearest ? 'Terdekat' : 'Kurasi';

  String get layoutLabel => isGridView.value ? 'Kartu' : 'List';

  String get locationText {
    if (isLocationLoading.value) return 'Cek lokasi...';
    if (userLocation.value == null) return 'Lokasi belum aktif';
    return sortByNearest ? 'Terdekat aktif' : 'Semua tempat';
  }

  String get sectionTitle {
    if (locationActive) return 'Terdekat dari Lokasimu';
    return activeCategoryOrNull.isEmpty
        ? 'Semua Destinasi'
        : activeCategoryOrNull;
  }

  int get totalPages {
    return math.max(1, (filteredDestinations.length / pageSize).ceil());
  }

  int get safePage {
    return currentPage.value.clamp(1, totalPages).toInt();
  }

  int get pageStartIndex {
    if (filteredDestinations.isEmpty) return 0;
    return (safePage - 1) * pageSize;
  }

  int get pageEndIndex {
    return math.min(pageStartIndex + pageSize, filteredDestinations.length);
  }

  String get resultSubtitle {
    if (filteredDestinations.isEmpty) return 'Tidak ada hasil';
    return '${pageStartIndex + 1}-$pageEndIndex dari ${filteredDestinations.length}';
  }

  bool get canPrevious => safePage > 1;

  bool get canNext => safePage < totalPages;

  Future<void> loadExploreData() async {
    if (isLoading.value) return;

    isLoading.value = true;
    clearError();
    try {
      await loadLocationAndDistances();
      final destinations = await _destinationService.getAllDestinations();
      allDestinations.assignAll(destinations);
      applyFilters();
    } catch (error) {
      errorMessage.value = humanizeError(error);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshExploreData() async {
    if (isRefreshing.value) return;

    isRefreshing.value = true;
    clearError();
    try {
      await loadLocationAndDistances();
      final destinations = await _destinationService.getAllDestinations();
      allDestinations.assignAll(destinations);
      applyFilters(resetPage: false);
    } catch (error) {
      errorMessage.value = humanizeError(error);
    } finally {
      isRefreshing.value = false;
    }
  }

  void setSearchQuery(String value) {
    searchQuery.value = value;
    applyFilters();
  }

  void setCategory(String value) {
    selectedCategory.value = value.trim();
    applyFilters();
  }

  void setType(String value) {
    selectedType.value = value.trim();
    applyFilters();
  }

  void setSort(String value) {
    selectedSort.value = value == sortCurated ? sortCurated : sortNearest;
    applyFilters();
  }

  void setLayout(bool grid) {
    isGridView.value = grid;
  }

  void clearFilters() {
    searchQuery.value = '';
    selectedCategory.value = defaultCategory;
    selectedType.value = '';
    selectedSort.value = sortNearest;
    isGridView.value = true;
    resetSignal.value++;
    applyFilters();
    refreshExploreData();
  }

  void applyFilters({bool resetPage = true}) {
    if (resetPage) currentPage.value = 1;

    final filtered = const FilterDestinationsUseCase().call(
      allDestinations,
      FilterModel(
        query: searchQuery.value,
        category: activeCategoryOrNull.isEmpty ? null : activeCategoryOrNull,
      ),
    );

    final sorted = _applySort(filtered);
    filteredDestinations.assignAll(sorted);
    _applyPagination();
  }

  Future<void> loadLocationAndDistances() async {
    isLocationLoading.value = true;
    try {
      userLocation.value = await _locationService.getCurrentPositionOrNull();
    } finally {
      isLocationLoading.value = false;
    }
  }

  void clearError() {
    errorMessage.value = '';
  }

  void nextPage() {
    if (!canNext) return;
    currentPage.value = safePage + 1;
    _applyPagination();
  }

  void previousPage() {
    if (!canPrevious) return;
    currentPage.value = safePage - 1;
    _applyPagination();
  }

  List<DestinationModel> _applySort(List<DestinationModel> items) {
    final position = userLocation.value;
    if (!sortByNearest || position == null) return items;

    return _locationService.sortByDistance(
      destinations: items,
      userLat: position.latitude,
      userLon: position.longitude,
    );
  }

  void _applyPagination() {
    final page = safePage;
    if (currentPage.value != page) currentPage.value = page;

    final items = filteredDestinations.isEmpty
        ? <DestinationModel>[]
        : filteredDestinations.sublist(pageStartIndex, pageEndIndex);
    pagedDestinations.assignAll(items);
    _updateDistanceLabels(items);
  }

  void _updateDistanceLabels(List<DestinationModel> items) {
    final position = userLocation.value;
    final labels = <String, String>{};

    if (position != null) {
      for (final item in items) {
        final meters = _locationService.distanceInMeters(
          fromLat: position.latitude,
          fromLon: position.longitude,
          toLat: item.latitude,
          toLon: item.longitude,
        );
        labels[item.id] = _locationService.formatDistance(meters);
      }
    }

    distanceLabels.assignAll(labels);
  }
}
