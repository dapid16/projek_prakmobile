import 'dart:developer' as developer;

import 'package:hive/hive.dart';

import 'package:jogjasplorasi/database/auth_local_storage.dart';
import 'package:jogjasplorasi/database/database_seeder.dart';
import 'package:jogjasplorasi/database/favorite_local_storage.dart';
import 'package:jogjasplorasi/database/hive_boxes.dart';
import 'package:jogjasplorasi/data/models/destination_model.dart';

class DestinationService {
  DestinationService({
    AuthLocalStorage? authLocalStorage,
    FavoriteLocalStorage? favoriteLocalStorage,
  })  : _authLocalStorage = authLocalStorage ?? AuthLocalStorage(),
        _favoriteLocalStorage = favoriteLocalStorage ?? FavoriteLocalStorage();

  final AuthLocalStorage _authLocalStorage;
  final FavoriteLocalStorage _favoriteLocalStorage;

  Box<DestinationModel> get _box =>
      Hive.box<DestinationModel>(HiveBoxes.destinations);

  Future<List<DestinationModel>> getAllDestinations() async {
    final box = await _ensureSeededBox();
    return box.values
        .where((destination) => destination.isActive)
        .map(_withFavoriteState)
        .toList()
      ..sort(_defaultSort);
  }

  Future<DestinationModel?> getDestinationById(String id) async {
    final normalized = _normalize(id);
    if (normalized.isEmpty) return null;

    final box = await _ensureSeededBox();
    final direct = box.get(id);
    if (direct != null) return _withFavoriteState(direct);

    for (final destination in box.values) {
      if (_normalize(destination.id) == normalized) {
        return _withFavoriteState(destination);
      }
    }
    return null;
  }

  Future<DestinationModel?> getDestinationBySlug(String slug) async {
    final normalized = _normalize(slug);
    if (normalized.isEmpty) return null;

    final box = await _ensureSeededBox();
    final direct = box.get(slug);
    if (direct != null) return _withFavoriteState(direct);

    for (final destination in box.values) {
      if (_normalize(destination.slug) == normalized) {
        return _withFavoriteState(destination);
      }
    }
    return null;
  }

  Future<DestinationModel?> getDestinationByIdOrSlug(String idOrSlug) async {
    return await getDestinationById(idOrSlug) ??
        await getDestinationBySlug(idOrSlug);
  }

  Future<List<DestinationModel>> searchDestinations(String query) async {
    final normalizedQuery = _normalize(query);
    final all = await getAllDestinations();
    if (normalizedQuery.isEmpty) return all;

    return all.where((destination) {
      final searchable = <String>[
        destination.name,
        destination.slug,
        destination.type,
        destination.category,
        destination.description,
        destination.sourceDescription,
        destination.story,
        destination.localInsight,
        destination.address,
        ...destination.tags,
      ].map(_normalize).join(' ');

      return searchable.contains(normalizedQuery);
    }).toList();
  }

  Future<List<DestinationModel>> filterDestinations({
    String? category,
    String? type,
    double? minRating,
  }) async {
    final normalizedCategory = _normalize(category ?? '');
    final normalizedType = _normalize(type ?? '');
    final all = await getAllDestinations();

    return all.where((destination) {
      final categoryMatches = normalizedCategory.isEmpty ||
          _normalize(destination.category) == normalizedCategory ||
          destination.tags.any((tag) => _normalize(tag) == normalizedCategory);
      final typeMatches = normalizedType.isEmpty ||
          _normalize(destination.type) == normalizedType;
      final ratingMatches =
          minRating == null || destination.rating >= minRating;

      return categoryMatches && typeMatches && ratingMatches;
    }).toList();
  }

  Future<List<DestinationModel>> getFeaturedDestinations() async {
    final all = await getAllDestinations();
    final featured = all
        .where(
          (destination) =>
              destination.isFeatured ||
              destination.culturalValue >= 4 ||
              destination.rating >= 4.7,
        )
        .toList()
      ..sort(_popularSort);
    return featured;
  }

  Future<List<DestinationModel>> getPopularDestinations() async {
    final all = await getAllDestinations();
    return all..sort(_popularSort);
  }

  Future<List<DestinationModel>> getRecommendedDestinations() async {
    final featured = await getFeaturedDestinations();
    if (featured.isNotEmpty) return featured;
    return getPopularDestinations();
  }

  Future<void> upsertDestination(
    DestinationModel destination, {
    bool preserveFavorite = true,
  }) async {
    final box = await _ensureSeededBox();
    final key = _keyFor(destination);
    final existing = await getDestinationByIdOrSlug(key);
    await box.put(
      key,
      destination.copyWith(
        isFavorite: preserveFavorite
            ? destination.isFavorite || (existing?.isFavorite ?? false)
            : destination.isFavorite,
      ),
    );
  }

  Future<List<DestinationModel>> syncLocalCache(
    List<DestinationModel> destinations,
  ) async {
    final box = await _ensureSeededBox();
    final favoriteKeys = box.values
        .where((destination) => destination.isFavorite)
        .expand((destination) => <String>[destination.id, destination.slug])
        .where((key) => key.trim().isNotEmpty)
        .toSet();

    final merged = <DestinationModel>[];
    for (final destination in destinations) {
      final key = _keyFor(destination);
      final existing = await getDestinationByIdOrSlug(key);
      final favorite = _isFavoriteDestination(destination) ||
          favoriteKeys.contains(destination.id) ||
          favoriteKeys.contains(destination.slug) ||
          (existing?.isFavorite ?? false);
      final mergedDestination = destination.copyWith(
        isFavorite: favorite,
      );

      await box.put(key, mergedDestination);
      merged.add(mergedDestination);
    }

    return merged;
  }

  Future<List<DestinationModel>> similarDestinations(
    DestinationModel destination, {
    int limit = 3,
  }) async {
    final all = await getAllDestinations();
    return all
        .where(
          (item) =>
              item.id != destination.id &&
              item.slug != destination.slug &&
              _normalize(item.category) == _normalize(destination.category),
        )
        .take(limit)
        .toList();
  }

  List<DestinationModel> cachedSimilar(
    DestinationModel destination, {
    int limit = 3,
  }) {
    try {
      return _box.values
          .map(_withFavoriteState)
          .where(
            (item) =>
                item.id != destination.id &&
                item.slug != destination.slug &&
                _normalize(item.category) == _normalize(destination.category),
          )
          .take(limit)
          .toList();
    } catch (error, stackTrace) {
      developer.log(
        'Destination cache is not ready for similar lookup.',
        name: 'DestinationService',
        error: error,
        stackTrace: stackTrace,
      );
      return const <DestinationModel>[];
    }
  }

  DestinationModel? getCachedDestination(String idOrSlug) {
    try {
      final normalized = _normalize(idOrSlug);
      if (normalized.isEmpty) return null;

      final direct = _box.get(idOrSlug);
      if (direct != null) return _withFavoriteState(direct);

      for (final destination in _box.values) {
        if (_normalize(destination.id) == normalized ||
            _normalize(destination.slug) == normalized) {
          return _withFavoriteState(destination);
        }
      }
    } catch (error, stackTrace) {
      developer.log(
        'Destination cache is not ready for detail lookup.',
        name: 'DestinationService',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  Future<Box<DestinationModel>> _ensureSeededBox() async {
    final box = _box;
    if (box.isEmpty) {
      developer.log(
        'Destination box is empty; seeding local destination data.',
        name: 'DestinationService',
      );
      await DatabaseSeeder.seedInitialData();
    }
    return box;
  }

  int _defaultSort(DestinationModel a, DestinationModel b) {
    final featuredCompare = _featuredRank(b).compareTo(_featuredRank(a));
    if (featuredCompare != 0) return featuredCompare;
    return a.name.compareTo(b.name);
  }

  int _popularSort(DestinationModel a, DestinationModel b) {
    final ratingCompare = b.rating.compareTo(a.rating);
    if (ratingCompare != 0) return ratingCompare;
    final culturalCompare = b.culturalValue.compareTo(a.culturalValue);
    if (culturalCompare != 0) return culturalCompare;
    return a.name.compareTo(b.name);
  }

  int _featuredRank(DestinationModel destination) {
    if (destination.isFeatured) return 2;
    if (destination.culturalValue >= 4 || destination.rating >= 4.7) return 1;
    return 0;
  }

  String _keyFor(DestinationModel destination) {
    if (destination.slug.trim().isNotEmpty) return destination.slug;
    return destination.id;
  }

  DestinationModel _withFavoriteState(DestinationModel destination) {
    return destination.copyWith(
      isFavorite: _isFavoriteDestination(destination),
    );
  }

  bool _isFavoriteDestination(DestinationModel destination) {
    final favoriteSlugs = _favoriteLocalStorage.favoriteSlugs(_ownerKey);
    return favoriteSlugs.contains(destination.slug) ||
        favoriteSlugs.contains(destination.id);
  }

  String get _ownerKey {
    final user = _authLocalStorage.currentUser();
    final email = user?.email ?? _authLocalStorage.currentUserEmail;
    if (email == null || email.trim().isEmpty) {
      return FavoriteLocalStorage.guestOwnerKey;
    }
    return 'user.${email.trim().toLowerCase()}';
  }

  String _normalize(String value) {
    return value
        .toLowerCase()
        .replaceAll(RegExp(r'[_-]+'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }
}
