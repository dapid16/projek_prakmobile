import 'package:jogjasplorasi/database/auth_local_storage.dart';
import 'package:jogjasplorasi/database/favorite_local_storage.dart';
import 'package:jogjasplorasi/data/models/destination_model.dart';
import 'package:jogjasplorasi/data/services/destination_service.dart';

class FavoriteService {
  FavoriteService({
    required FavoriteLocalStorage favoriteLocalStorage,
    required AuthLocalStorage authLocalStorage,
    required DestinationService destinationService,
  })  : _favoriteLocalStorage = favoriteLocalStorage,
        _authLocalStorage = authLocalStorage,
        _destinationService = destinationService;

  final FavoriteLocalStorage _favoriteLocalStorage;
  final AuthLocalStorage _authLocalStorage;
  final DestinationService _destinationService;

  Future<List<DestinationModel>> getFavorites() async {
    await _migrateLegacyFavoritesIfNeeded();

    final slugs = await getFavoriteSlugs();
    final favorites = <DestinationModel>[];
    final staleSlugs = <String>[];

    for (final slug in slugs) {
      final destination =
          await _destinationService.getDestinationBySlug(slug) ??
              await _destinationService.getDestinationById(slug);
      if (destination == null) {
        staleSlugs.add(slug);
        continue;
      }

      favorites.add(destination.copyWith(isFavorite: true));
    }

    for (final slug in staleSlugs) {
      await _favoriteLocalStorage.removeFavoriteForOwner(_ownerKey, slug);
    }

    favorites.sort((a, b) => a.name.compareTo(b.name));
    return favorites;
  }

  List<DestinationModel> getCachedFavorites() {
    final slugs = _favoriteLocalStorage.favoriteSlugs(_ownerKey);
    final favorites = <DestinationModel>[];

    for (final slug in slugs) {
      final destination = _destinationService.getCachedDestination(slug);
      if (destination != null) {
        favorites.add(destination.copyWith(isFavorite: true));
      }
    }

    favorites.sort((a, b) => a.name.compareTo(b.name));
    return favorites;
  }

  Future<Set<String>> getFavoriteSlugs() async {
    await _migrateLegacyFavoritesIfNeeded();
    return _favoriteLocalStorage.favoriteSlugs(_ownerKey);
  }

  Set<String> getCachedFavoriteSlugs() {
    return _favoriteLocalStorage.favoriteSlugs(_ownerKey);
  }

  Future<bool> isFavorite(String destinationIdOrSlug) async {
    final slug = await _stableSlug(destinationIdOrSlug);
    if (slug == null) return false;
    return _favoriteLocalStorage.isFavoriteForOwner(_ownerKey, slug);
  }

  bool isFavoriteSync(String destinationIdOrSlug, {bool fallback = false}) {
    final destination =
        _destinationService.getCachedDestination(destinationIdOrSlug);
    final slug = _slugFor(destination) ?? destinationIdOrSlug;
    return _favoriteLocalStorage.isFavoriteForOwner(_ownerKey, slug) ||
        fallback;
  }

  Future<void> addFavorite(String destinationIdOrSlug) async {
    final destination =
        await _destinationService.getDestinationByIdOrSlug(destinationIdOrSlug);
    final slug = _slugFor(destination) ?? destinationIdOrSlug;
    await _favoriteLocalStorage.addFavoriteForOwner(_ownerKey, slug);
    await _syncDestinationFlags();
  }

  Future<void> removeFavorite(String destinationIdOrSlug) async {
    final slug = await _stableSlug(destinationIdOrSlug) ?? destinationIdOrSlug;
    await _favoriteLocalStorage.removeFavoriteForOwner(_ownerKey, slug);
    await _favoriteLocalStorage.removeLegacyFavoriteKey(destinationIdOrSlug);
    await _syncDestinationFlags();
  }

  Future<bool> toggleFavorite(String destinationIdOrSlug) async {
    final currentlyFavorite = await isFavorite(destinationIdOrSlug);
    if (currentlyFavorite) {
      await removeFavorite(destinationIdOrSlug);
      return false;
    }

    await addFavorite(destinationIdOrSlug);
    return true;
  }

  Future<void> refreshDestinationFlags() {
    return _refreshDestinationFlags();
  }

  Future<void> _migrateLegacyFavoritesIfNeeded() async {
    final ownerKey = _ownerKey;
    final current = _favoriteLocalStorage.favoriteSlugs(ownerKey);
    final legacyFavoriteIds = _favoriteLocalStorage.favoriteIds();
    final legacyDestinationSlugs =
        _favoriteLocalStorage.legacyFavoriteDestinationSlugs();

    if (legacyFavoriteIds.isEmpty && legacyDestinationSlugs.isEmpty) return;

    final next = <String>{...current};
    for (final id in legacyFavoriteIds) {
      final slug = await _stableSlug(id);
      if (slug != null) next.add(slug);
      await _favoriteLocalStorage.removeLegacyFavoriteKey(id);
    }
    next.addAll(legacyDestinationSlugs);

    await _favoriteLocalStorage.saveFavoriteSlugs(ownerKey, next);
  }

  Future<void> _refreshDestinationFlags() async {
    await _migrateLegacyFavoritesIfNeeded();
    await _syncDestinationFlags();
  }

  Future<void> _syncDestinationFlags() async {
    final favoriteSlugs = _favoriteLocalStorage.favoriteSlugs(_ownerKey);
    final destinations = await _destinationService.getAllDestinations();

    for (final destination in destinations) {
      final slug = _slugFor(destination);
      if (slug == null) continue;

      final isFavorite = favoriteSlugs.contains(slug);
      if (destination.isFavorite != isFavorite) {
        await _destinationService.upsertDestination(
          destination.copyWith(isFavorite: isFavorite),
          preserveFavorite: false,
        );
      }
    }
  }

  Future<String?> _stableSlug(String destinationIdOrSlug) async {
    final destination =
        await _destinationService.getDestinationByIdOrSlug(destinationIdOrSlug);
    return _slugFor(destination) ?? destinationIdOrSlug.trim();
  }

  String? _slugFor(DestinationModel? destination) {
    if (destination == null) return null;
    if (destination.slug.trim().isNotEmpty) return destination.slug;
    if (destination.id.trim().isNotEmpty) return destination.id;
    return null;
  }

  String get _ownerKey {
    final user = _authLocalStorage.currentUser();
    final email = user?.email ?? _authLocalStorage.currentUserEmail;
    if (email == null || email.trim().isEmpty) {
      return FavoriteLocalStorage.guestOwnerKey;
    }
    return 'user.${email.trim().toLowerCase()}';
  }
}
