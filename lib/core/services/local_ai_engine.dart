import '../../shared/models/destination.dart';

/// Context inferred from the user query – which thematic intent was detected.
class QueryContext {
  const QueryContext({
    this.wantsNight = false,
    this.wantsCulinary = false,
    this.wantsCulture = false,
    this.wantsNature = false,
  });

  final bool wantsNight;
  final bool wantsCulinary;
  final bool wantsCulture;
  final bool wantsNature;
}

/// Guide reply result with answer text and referenced destination IDs.
class GuideReply {
  const GuideReply({
    required this.answer,
    required this.citedDestinationIds,
    required this.confidence,
  });

  final String answer;
  final List<String> citedDestinationIds;
  final String confidence; // 'low', 'medium', 'high'
}

/// Day-plan for itinerary.
class ItineraryDay {
  const ItineraryDay({required this.day, required this.stops});

  final int day;
  final List<ItineraryStop> stops;
}

/// Single stop inside an itinerary day.
class ItineraryStop {
  const ItineraryStop({
    required this.order,
    required this.destinationId,
    required this.name,
    required this.type,
    required this.category,
    required this.address,
    required this.reason,
  });

  final int order;
  final String destinationId;
  final String name;
  final String type;
  final String category;
  final String address;
  final String reason;
}

/// Ported from `backend/src/utils/aiGuideEngine.js`.
///
/// Provides local (no-network) AI-like guide features:
/// - Text tokenisation & keyword matching
/// - Intent detection (night / culinary / culture / nature)
/// - Destination relevance scoring for search queries
/// - Local guide reply generation
/// - Itinerary building
class LocalAiEngine {
  const LocalAiEngine();

  // ────────────────── Tokenisation ──────────────────────────

  /// Lowercases, strips special characters, and splits into word tokens.
  List<String> tokenize(String? text) {
    return (text ?? '')
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9\u00c0-\u024f\u1e00-\u1eff\s-]'), ' ')
        .split(RegExp(r'\s+'))
        .where((token) => token.isNotEmpty)
        .toList();
  }

  /// Builds a searchable text blob from all relevant destination fields.
  String _destinationText(DestinationModel d) {
    return [
      d.name,
      d.type,
      d.category,
      d.description,
      d.story,
      d.localInsight,
      d.address,
      d.bestTimeToVisit,
      d.recommendedDuration,
      d.ticketPrice,
      ...d.tags,
    ].where((s) => s.isNotEmpty).join(' ');
  }

  // ────────────────── Intent inference ─────────────────────

  /// Detects thematic intent from the user query tokens.
  QueryContext inferQueryContext(List<String> tokens) {
    final joined = tokens.join(' ');
    return QueryContext(
      wantsNight: RegExp(r'malam|sore|sunset|senja').hasMatch(joined),
      wantsCulinary: RegExp(r'kuliner|makan|murah|bakmi|gudeg|sate|kopi|warung')
          .hasMatch(joined),
      wantsCulture:
          RegExp(r'budaya|sejarah|candi|museum|seni|ramayana|pertunjukan')
              .hasMatch(joined),
      wantsNature:
          RegExp(r'alam|pantai|bukit|hutan|view|foto|sunrise').hasMatch(joined),
    );
  }

  // ──────────────── Destination scoring ────────────────────

  /// Scores a [destination] against [queryTokens] and inferred [context].
  /// Higher = more relevant.
  double scoreDestination(
    DestinationModel destination,
    List<String> queryTokens, {
    QueryContext context = const QueryContext(),
  }) {
    final haystack = _destinationText(destination).toLowerCase();
    final category = destination.category.toLowerCase();
    final name = destination.name.toLowerCase();
    final tags = destination.tags.map((t) => t.toLowerCase()).toList();

    double score = 0;

    for (final token in queryTokens) {
      if (haystack.contains(token)) score += 8;
      if (name.contains(token)) score += 12;
      if (tags.any((tag) => tag.contains(token))) score += 8;
      if (category.contains(token)) score += 10;
    }

    if (context.wantsNight &&
        RegExp(r'malam|sore|senja|ramayana|kuliner|warung|kopi|alun|malioboro')
            .hasMatch(haystack)) {
      score += 22;
    }
    if (context.wantsCulinary &&
        RegExp(r'kuliner|makan|bakmi|gudeg|sate|kopi|warung|resto|angkringan|masakan')
            .hasMatch(haystack)) {
      score += 22;
    }
    if (context.wantsCulture &&
        RegExp(r'budaya|sejarah|candi|museum|seni|ramayana|keraton')
            .hasMatch(haystack)) {
      score += 18;
    }
    if (context.wantsNature &&
        RegExp(r'alam|pantai|bukit|hutan|view|foto|sunrise|sunset')
            .hasMatch(haystack)) {
      score += 18;
    }

    if (destination.isFeatured) score += 7;
    score += destination.rating * 2;
    score += destination.culturalValue * 0.8;

    return score;
  }

  // ─────────────── Relevant destination picker ─────────────

  /// Picks the most relevant destinations for [userMessage] from [destinations].
  List<DestinationModel> pickRelevantDestinations(
    List<DestinationModel> destinations,
    String userMessage, {
    int limit = 6,
  }) {
    final queryTokens = tokenize(userMessage);
    final inferred = inferQueryContext(queryTokens);

    final scored = destinations
        .map((d) => (
              destination: d,
              score: scoreDestination(d, queryTokens, context: inferred),
            ))
        .where((entry) => entry.score > 0)
        .toList()
      ..sort((a, b) => b.score.compareTo(a.score));

    return scored.take(limit).map((entry) => entry.destination).toList();
  }

  // ─────────────── Category classification ─────────────────

  /// Classifies a destination into a human-readable category label.
  String cleanCategory(DestinationModel destination) {
    final text = [
      destination.category,
      ...destination.tags,
      destination.name,
    ].join(' ').toLowerCase();

    if (RegExp(r'bakmi|sate|gudeg|warung|kuliner|makan|kopi|angkringan|resto|masakan')
        .hasMatch(text)) {
      return 'Kuliner';
    }
    if (RegExp(r'candi|sejarah|heritage').hasMatch(text)) return 'Sejarah';
    if (RegExp(r'museum|seni|galeri|ramayana|budaya|keraton').hasMatch(text)) {
      return 'Budaya';
    }
    if (RegExp(r'pantai|bukit|alam|hutan|viewpoint|foto').hasMatch(text)) {
      return 'Alam';
    }

    final raw = destination.category.trim();
    if (raw.isNotEmpty) return '${raw[0].toUpperCase()}${raw.substring(1)}';
    return 'Wisata';
  }

  // ─────────────── Google Maps URL helper ──────────────────

  String googleMapsUrl(DestinationModel destination) {
    if (destination.latitude != 0 && destination.longitude != 0) {
      return 'https://www.google.com/maps/search/?api=1'
          '&query=${destination.latitude},${destination.longitude}';
    }
    final query = Uri.encodeComponent('${destination.name} Yogyakarta');
    return 'https://www.google.com/maps/search/?api=1&query=$query';
  }

  // ────────────── Destination formatting ───────────────────

  String _formatDestination(DestinationModel destination, int index) {
    final category = cleanCategory(destination);
    final maps = googleMapsUrl(destination);
    final description = destination.localInsight.isNotEmpty
        ? destination.localInsight
        : destination.description.isNotEmpty
            ? destination.description
            : destination.story.isNotEmpty
                ? destination.story
                : 'Destinasi ini tersedia di database JogjaSplorasi.';

    final details = <String>[];
    if (destination.openHours.isNotEmpty && destination.openHours != '-') {
      details.add('Jam: ${destination.openHours}');
    }
    if (destination.ticketPrice.isNotEmpty && destination.ticketPrice != '-') {
      details.add('Tiket: ${destination.ticketPrice}');
    }
    if (destination.bestTimeToVisit.isNotEmpty) {
      details.add('Waktu cocok: ${destination.bestTimeToVisit}');
    }

    final detailLine = details.isNotEmpty
        ? '   ${details.join(' • ')}'
        : '   Detail jam/harga sebaiknya dicek kembali di sumber resmi.';

    return [
      '$index. ${destination.name} ($category)',
      '   $description',
      detailLine,
      '   Maps: $maps',
    ].join('\n');
  }

  // ────────────── Local guide reply ────────────────────────

  /// Builds a fully local guide reply (no LLM / no network).
  /// Faithfully ported from `buildLocalGuideReply` in JS.
  GuideReply buildLocalGuideReply({
    required String message,
    required List<DestinationModel> destinations,
    String? userName,
  }) {
    final relevant = pickRelevantDestinations(destinations, message, limit: 4);
    final greeting =
        'Sugeng rawuh${userName != null ? ', $userName' : ''}. '
        'Nggih, saya bantu pilihkan dari database JogjaSplorasi.';

    if (relevant.isEmpty) {
      // Fallback: top-rated destinations
      final featured = destinations.toList()
        ..sort((a, b) => b.rating.compareTo(a.rating));
      final top = featured.take(3).toList();

      final lines = <String>[
        greeting,
        '',
        'Saya belum menemukan destinasi yang sangat pas dari pertanyaan '
            'panjenengan. Monggo, sebagai alternatif ini pilihan populer yang '
            'bisa dipertimbangkan:',
        '',
        for (var i = 0; i < top.length; i++)
          _formatDestination(top[i], i + 1),
        '',
        'Matur nuwun. Panjenengan bisa memperjelas minat seperti kuliner, '
            'budaya, alam, dekat Malioboro, murah, atau cocok malam hari.',
      ];

      return GuideReply(
        answer: lines.join('\n'),
        citedDestinationIds: top.map((d) => d.id).toList(),
        confidence: 'low',
      );
    }

    final lines = <String>[
      greeting,
      '',
      'Rekomendasi yang cocok untuk panjenengan:',
      '',
      for (var i = 0; i < relevant.length; i++)
        _formatDestination(relevant[i], i + 1),
      '',
      'Tips pemandu: sebelum berangkat, monggo cek kembali jam operasional '
          'dan rute Maps agar perjalanan lebih nyaman. Matur nuwun.',
    ];

    return GuideReply(
      answer: lines.join('\n'),
      citedDestinationIds: relevant.map((d) => d.id).toList(),
      confidence: 'medium',
    );
  }

  // ────────────── Itinerary builder ────────────────────────

  /// Builds a multi-day itinerary plan from [destinations].
  ///
  /// [pace] can be 'slow' (3/day), 'normal' (4/day), or 'fast' (5/day).
  List<ItineraryDay> buildItinerary({
    required List<DestinationModel> destinations,
    int days = 1,
    String pace = 'normal',
  }) {
    final perDay = switch (pace) {
      'slow' => 3,
      'fast' => 5,
      _ => 4,
    };

    // Sort by combined quality metric (same as JS).
    final sorted = destinations.toList()
      ..sort((a, b) {
        final rb = b.rating + b.culturalValue / 10 + (b.isFeatured ? 1 : 0);
        final ra = a.rating + a.culturalValue / 10 + (a.isFeatured ? 1 : 0);
        return rb.compareTo(ra);
      });

    final available = sorted.take(days * perDay).toList();
    final plan = <ItineraryDay>[];

    for (var day = 1; day <= days; day++) {
      final start = (day - 1) * perDay;
      final end = (start + perDay).clamp(0, available.length);
      final stops = <ItineraryStop>[];

      for (var i = start; i < end; i++) {
        final d = available[i];
        stops.add(ItineraryStop(
          order: i - start + 1,
          destinationId: d.id,
          name: d.name,
          type: d.type,
          category: cleanCategory(d),
          address: d.address,
          reason: d.localInsight.isNotEmpty ? d.localInsight : d.description,
        ));
      }

      plan.add(ItineraryDay(day: day, stops: stops));
    }

    return plan;
  }
}
