import 'package:get/get.dart';

import 'package:jogjasplorasi/data/models/destination.dart';
import 'package:jogjasplorasi/data/services/favorite_service.dart';

class FavoriteController extends GetxController {
  FavoriteController(this._favoriteService);

  final FavoriteService _favoriteService;

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxList<DestinationModel> favorites = <DestinationModel>[].obs;
  final RxSet<String> favoriteSlugs = <String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    _loadCachedState();
    fetchFavorites();
  }

  Future<List<DestinationModel>> fetchFavorites({
    bool forceRefresh = false,
  }) async {
    if (isLoading.value && !forceRefresh) return getFavorites();

    isLoading.value = true;
    errorMessage.value = '';

    try {
      final nextFavorites = await _favoriteService.getFavorites();
      final nextSlugs = await _favoriteService.getFavoriteSlugs();
      favorites.assignAll(nextFavorites);
      favoriteSlugs.assignAll(nextSlugs);
      return getFavorites();
    } catch (_) {
      _loadCachedState();
      errorMessage.value =
          'Favorit belum bisa dimuat dari penyimpanan perangkat ini.';
      return getFavorites();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshFavorites() async {
    await fetchFavorites(forceRefresh: true);
  }

  List<DestinationModel> getFavorites() {
    return favorites.toList(growable: false);
  }

  Set<String> getFavoriteSlugs() {
    return favoriteSlugs.toSet();
  }

  String favoriteKey(DestinationModel destination) {
    if (destination.slug.trim().isNotEmpty) return destination.slug;
    return destination.id;
  }

  bool isDestinationFavorite(DestinationModel destination) {
    final key = favoriteKey(destination);
    return isFavorite(key) ||
        (key != destination.id && isFavorite(destination.id));
  }

  bool isFavorite(String destinationIdOrSlug) {
    if (favoriteSlugs.contains(destinationIdOrSlug)) return true;
    return _favoriteService.isFavoriteSync(destinationIdOrSlug);
  }

  Future<void> addFavorite(String destinationIdOrSlug) async {
    errorMessage.value = '';

    try {
      await _favoriteService.addFavorite(destinationIdOrSlug);
      _loadCachedState();
      await fetchFavorites(forceRefresh: true);
    } catch (_) {
      errorMessage.value = 'Favorit belum bisa ditambahkan. Coba ulangi lagi.';
    }
  }

  Future<void> removeFavorite(String destinationIdOrSlug) async {
    errorMessage.value = '';

    try {
      await _favoriteService.removeFavorite(destinationIdOrSlug);
      _loadCachedState();
      await fetchFavorites(forceRefresh: true);
    } catch (_) {
      errorMessage.value = 'Favorit belum bisa dihapus. Coba ulangi lagi.';
    }
  }

  Future<bool> toggleFavorite(String destinationIdOrSlug) async {
    errorMessage.value = '';

    try {
      final isNowFavorite =
          await _favoriteService.toggleFavorite(destinationIdOrSlug);
      _loadCachedState();
      await fetchFavorites(forceRefresh: true);
      return isNowFavorite;
    } catch (_) {
      errorMessage.value = 'Favorit belum bisa diperbarui. Coba ulangi lagi.';
      return isFavorite(destinationIdOrSlug);
    }
  }

  void _loadCachedState() {
    final cachedSlugs = _favoriteService.getCachedFavoriteSlugs();
    final cachedFavorites = _favoriteService.getCachedFavorites();
    favoriteSlugs.assignAll(cachedSlugs);

    if (cachedFavorites.isNotEmpty ||
        cachedSlugs.isEmpty ||
        favorites.isEmpty) {
      favorites.assignAll(cachedFavorites);
    }
  }
}
