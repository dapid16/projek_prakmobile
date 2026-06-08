import 'package:hive/hive.dart';

import 'package:jogjasplorasi/data/models/destination_model.dart';
import 'package:jogjasplorasi/database/hive_boxes.dart';

class FavoriteLocalStorage {
  static const guestOwnerKey = 'guest';

  Box<dynamic> get _favorites => Hive.box<dynamic>(HiveBoxes.favorites);
  Box<DestinationModel> get _destinations =>
      Hive.box<DestinationModel>(HiveBoxes.destinations);

  bool isFavorite(String destinationId) {
    final value = _favorites.get(destinationId);
    if (value is bool) return value;
    final destination = _destinations.get(destinationId);
    return destination?.isFavorite ?? false;
  }

  bool isFavoriteForOwner(String ownerKey, String destinationSlug) {
    return favoriteSlugs(ownerKey).contains(destinationSlug);
  }

  List<String> favoriteIds() {
    return _favorites.keys
        .where((key) => _favorites.get(key) == true)
        .map((key) => key.toString())
        .toList();
  }

  List<String> legacyFavoriteDestinationSlugs() {
    return _destinations.values
        .where((destination) => destination.isFavorite)
        .map((destination) {
          if (destination.slug.trim().isNotEmpty) return destination.slug;
          return destination.id;
        })
        .where((key) => key.trim().isNotEmpty)
        .toList();
  }

  Set<String> favoriteSlugs(String ownerKey) {
    final value = _favorites.get(_ownerFavoritesKey(ownerKey));
    if (value is Set) return value.map((item) => item.toString()).toSet();
    if (value is List) return value.map((item) => item.toString()).toSet();
    if (value is String && value.trim().isNotEmpty) {
      return value
          .split(',')
          .map((item) => item.trim())
          .where((item) => item.isNotEmpty)
          .toSet();
    }
    return <String>{};
  }

  Future<void> saveFavoriteSlugs(
    String ownerKey,
    Set<String> destinationSlugs,
  ) async {
    await _favorites.put(
      _ownerFavoritesKey(ownerKey),
      destinationSlugs.toList()..sort(),
    );
  }

  Future<void> addFavoriteForOwner(
    String ownerKey,
    String destinationSlug,
  ) async {
    final slugs = favoriteSlugs(ownerKey)..add(destinationSlug);
    await saveFavoriteSlugs(ownerKey, slugs);
    await _setDestinationFavoriteFlag(destinationSlug, true);
  }

  Future<void> removeFavoriteForOwner(
    String ownerKey,
    String destinationSlug,
  ) async {
    final slugs = favoriteSlugs(ownerKey)..remove(destinationSlug);
    await saveFavoriteSlugs(ownerKey, slugs);
    await _setDestinationFavoriteFlag(destinationSlug, false);
  }

  Future<void> setFavorite(String destinationId, bool value) async {
    await _favorites.put(destinationId, value);

    final destination = _destinations.get(destinationId);
    if (destination != null) {
      await _destinations.put(
        destinationId,
        destination.copyWith(isFavorite: value),
      );
    }
  }

  Future<void> removeFavorite(String destinationId) async {
    await setFavorite(destinationId, false);
  }

  Future<void> removeLegacyFavoriteKey(String destinationId) async {
    await _favorites.delete(destinationId);
  }

  Future<void> _setDestinationFavoriteFlag(
    String destinationSlug,
    bool value,
  ) async {
    final destination = _destinations.get(destinationSlug);
    if (destination != null) {
      await _destinations.put(
        destinationSlug,
        destination.copyWith(isFavorite: value),
      );
    }
  }

  String _ownerFavoritesKey(String ownerKey) {
    return 'favorite_slugs.${ownerKey.trim().toLowerCase()}';
  }
}
