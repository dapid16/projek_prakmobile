import 'dart:math' as math;

import '../../shared/models/destination.dart';
import '../../shared/models/user.dart';

/// Result of scoring a single destination for recommendation ranking.
class ScoredDestination {
  const ScoredDestination({
    required this.destination,
    required this.distanceKm,
    required this.isOpenNow,
    required this.recommendationScore,
    required this.reason,
  });

  final DestinationModel destination;
  final double distanceKm;
  final bool isOpenNow;
  final double recommendationScore;
  final String reason;
}

/// Ported from `backend/src/utils/recommendationEngine.js`.
///
/// All algorithms (Haversine, hour-range parsing, preference scoring,
/// composite scoring, ranking) are faithfully translated to Dart.
class RecommendationService {
  const RecommendationService();

  // ─────────────────────── Haversine ───────────────────────

  static double _toRad(double value) => value * math.pi / 180;

  /// Calculates the great-circle distance in kilometres between two points
  /// using the Haversine formula.
  double distanceKm(double aLat, double aLng, double bLat, double bLng) {
    const double R = 6371;
    final dLat = _toRad(bLat - aLat);
    final dLng = _toRad(bLng - aLng);
    final lat1 = _toRad(aLat);
    final lat2 = _toRad(bLat);
    final h = math.pow(math.sin(dLat / 2), 2) +
        math.cos(lat1) * math.cos(lat2) * math.pow(math.sin(dLng / 2), 2);
    return 2 * R * math.atan2(math.sqrt(h), math.sqrt(1 - h));
  }

  // ──────────────────── Opening hours ─────────────────────

  /// Parses an opening-hours string like "08:00 - 17:00" or "8.00–22.30"
  /// into a `{start, end}` pair as fractional hours.
  /// Returns `null` when the string cannot be parsed.
  ({double start, double end})? parseHourRange(String? openingHours) {
    if (openingHours == null || openingHours.isEmpty) return null;
    final match = RegExp(r'(\d{1,2})[:.]?(\d{2})?\s*[-–]\s*(\d{1,2})[:.]?(\d{2})?')
        .firstMatch(openingHours);
    if (match == null) return null;
    final start = int.parse(match.group(1)!) +
        (int.tryParse(match.group(2) ?? '0') ?? 0) / 60;
    final end = int.parse(match.group(3)!) +
        (int.tryParse(match.group(4) ?? '0') ?? 0) / 60;
    return (start: start, end: end);
  }

  /// Whether [destination] is open at [now].
  /// If opening hours are unavailable or unparseable, returns `true`
  /// (assume open, matching the JS behaviour).
  bool isOpenNow(DestinationModel destination, {DateTime? now}) {
    final range = parseHourRange(destination.openHours);
    if (range == null) return true;
    final dateTime = now ?? DateTime.now();
    final hour = dateTime.hour + dateTime.minute / 60;
    if (range.end < range.start) {
      // overnight range, e.g. 20:00 – 03:00
      return hour >= range.start || hour <= range.end;
    }
    return hour >= range.start && hour <= range.end;
  }

  // ──────────────────── Type normalisation ─────────────────

  /// Normalises a destination type string to one of the canonical enum values.
  String? normalizeType(String? value) {
    final text = (value ?? '').toUpperCase().trim();
    if ({'TOURISM', 'CULINARY', 'CULTURE'}.contains(text)) return text;
    if ({'WISATA', 'DESTINATION'}.contains(text)) return 'TOURISM';
    if ({'KULINER', 'FOOD'}.contains(text)) return 'CULINARY';
    if ({'BUDAYA', 'CULTURAL'}.contains(text)) return 'CULTURE';
    return null;
  }

  // ─────────────────── Preference scoring ─────────────────

  /// Calculates a preference-based bonus score for [destination]
  /// relative to [preferences].
  double preferenceScore(
    DestinationModel destination,
    UserPreferenceModel? preferences,
  ) {
    if (preferences == null) return 0;

    final preferredTypes = preferences.preferredCategories
        .map(normalizeType)
        .whereType<String>()
        .toList();
    final preferredMoods = preferences.preferredMoods
        .map((v) => v.toLowerCase())
        .toList();
    final tags = destination.tags.map((v) => v.toLowerCase()).toList();

    double score = 0;
    if (preferredTypes.contains(destination.type)) score += 14;
    score += preferredMoods.where((mood) => tags.contains(mood)).length * 6;
    return score;
  }

  // ────────────────── Reason string builder ────────────────

  String _buildReason(
    DestinationModel destination,
    double distance,
    bool openNow,
    int alreadyShownCount,
    UserPreferenceModel? preferences,
  ) {
    final parts = <String>[
      '${distance.toStringAsFixed(1)} km dari lokasimu',
    ];
    if (openNow) parts.add('sedang cocok dikunjungi sekarang');
    if (destination.isFeatured) parts.add('termasuk rekomendasi unggulan');
    if (preferences != null && preferences.preferredMoods.isNotEmpty) {
      parts.add('sesuai preferensi jelajahmu');
    }
    if (alreadyShownCount == 0) {
      parts.add('belum pernah muncul di rekomendasi hari ini');
    }
    return '${parts.join(', ')}.';
  }

  // ──────────────────── Composite scoring ──────────────────

  /// Scores a single [destination] against the given [context].
  ///
  /// The formula matches the JS `scoreDestination` exactly:
  ///   distanceScore + ratingScore + culturalScore + featuredScore
  ///   + openScore + preferenceScore − repetitionPenalty
  ScoredDestination scoreDestination(
    DestinationModel destination, {
    required double lat,
    required double lng,
    UserPreferenceModel? preferences,
    Map<String, int> shownCounts = const {},
    DateTime? now,
  }) {
    final distance = distanceKm(lat, lng, destination.latitude, destination.longitude);
    final radius = preferences?.recommendationRadiusKm ?? 25;
    final openNow = isOpenNow(destination, now: now);
    final alreadyShownCount = shownCounts[destination.id] ?? 0;

    final distanceScore =
        math.max(0, 70 - (distance / math.max(radius, 1)) * 70).toDouble();
    final ratingScore = destination.rating * 9;
    final culturalScore = destination.culturalValue * 3.0;
    final featuredScore = destination.isFeatured ? 12.0 : 0.0;
    final openScore = openNow ? 10.0 : -12.0;
    final prefScore = preferenceScore(destination, preferences);
    final repetitionPenalty = alreadyShownCount * 15.0;

    final score = distanceScore +
        ratingScore +
        culturalScore +
        featuredScore +
        openScore +
        prefScore -
        repetitionPenalty;

    return ScoredDestination(
      destination: destination,
      distanceKm: double.parse(distance.toStringAsFixed(2)),
      isOpenNow: openNow,
      recommendationScore: double.parse(score.toStringAsFixed(2)),
      reason: _buildReason(
        destination,
        distance,
        openNow,
        alreadyShownCount,
        preferences,
      ),
    );
  }

  // ──────────────────── Ranking ────────────────────────────

  /// Ranks a list of [destinations] from best to worst recommendation.
  List<ScoredDestination> rankDestinations(
    List<DestinationModel> destinations, {
    required double lat,
    required double lng,
    UserPreferenceModel? preferences,
    Map<String, int> shownCounts = const {},
    DateTime? now,
  }) {
    final radius = preferences?.recommendationRadiusKm ?? 25;

    return destinations
        .map((d) => scoreDestination(
              d,
              lat: lat,
              lng: lng,
              preferences: preferences,
              shownCounts: shownCounts,
              now: now,
            ))
        .where((s) => s.distanceKm <= radius || s.destination.isFeatured)
        .toList()
      ..sort((a, b) => b.recommendationScore.compareTo(a.recommendationScore));
  }
}
