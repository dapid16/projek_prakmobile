import 'package:hive/hive.dart';

part 'destination.g.dart';

/// Full destination model translated from Prisma schema.
/// Now persists ALL fields to Hive (the old adapter only stored a subset).
///
/// TypeId: 1
@HiveType(typeId: 1)
class DestinationModel extends HiveObject {
  DestinationModel({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.latitude,
    required this.longitude,
    required this.imageUrl,
    required this.rating,
    required this.ticketPrice,
    required this.openHours,
    this.slug = '',
    this.type = '',
    this.story = '',
    this.localInsight = '',
    this.address = '',
    this.bestTimeToVisit = '',
    this.recommendedDuration = '',
    this.culturalValue = 0,
    this.isFeatured = false,
    this.isVerified = true,
    this.isActive = true,
    this.tags = const <String>[],
    this.isFavorite = false,
  });

  @HiveField(0)
  final String id;

  @HiveField(1)
  final String slug;

  @HiveField(2)
  final String name;

  @HiveField(3)
  final String type;

  @HiveField(4)
  final String category;

  @HiveField(5)
  final String description;

  @HiveField(6)
  final String story;

  @HiveField(7)
  final String localInsight;

  @HiveField(8)
  final String address;

  @HiveField(9)
  final double latitude;

  @HiveField(10)
  final double longitude;

  @HiveField(11)
  final String imageUrl;

  @HiveField(12)
  final double rating;

  @HiveField(13)
  final String ticketPrice;

  @HiveField(14)
  final String openHours;

  @HiveField(15)
  final String bestTimeToVisit;

  @HiveField(16)
  final String recommendedDuration;

  @HiveField(17)
  final int culturalValue;

  @HiveField(18)
  final bool isFeatured;

  @HiveField(19)
  final bool isVerified;

  @HiveField(20)
  final bool isActive;

  @HiveField(21)
  final List<String> tags;

  @HiveField(22)
  final bool isFavorite;

  /// Alias kept for backward compatibility with backend field name.
  String get openingHours => openHours;

  DestinationModel copyWith({
    String? id,
    String? slug,
    String? name,
    String? type,
    String? category,
    String? description,
    String? story,
    String? localInsight,
    String? address,
    double? latitude,
    double? longitude,
    String? imageUrl,
    double? rating,
    String? ticketPrice,
    String? openHours,
    String? bestTimeToVisit,
    String? recommendedDuration,
    int? culturalValue,
    bool? isFeatured,
    bool? isVerified,
    bool? isActive,
    List<String>? tags,
    bool? isFavorite,
  }) {
    return DestinationModel(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      name: name ?? this.name,
      type: type ?? this.type,
      category: category ?? this.category,
      description: description ?? this.description,
      story: story ?? this.story,
      localInsight: localInsight ?? this.localInsight,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      ticketPrice: ticketPrice ?? this.ticketPrice,
      openHours: openHours ?? this.openHours,
      bestTimeToVisit: bestTimeToVisit ?? this.bestTimeToVisit,
      recommendedDuration: recommendedDuration ?? this.recommendedDuration,
      culturalValue: culturalValue ?? this.culturalValue,
      isFeatured: isFeatured ?? this.isFeatured,
      isVerified: isVerified ?? this.isVerified,
      isActive: isActive ?? this.isActive,
      tags: tags ?? this.tags,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'slug': slug,
        'name': name,
        'type': type,
        'category': category,
        'description': description,
        'story': story,
        'localInsight': localInsight,
        'address': address,
        'latitude': latitude,
        'longitude': longitude,
        'imageUrl': imageUrl,
        'rating': rating,
        'ticketPrice': ticketPrice,
        'openHours': openHours,
        'openingHours': openHours,
        'bestTimeToVisit': bestTimeToVisit,
        'recommendedDuration': recommendedDuration,
        'culturalValue': culturalValue,
        'isFeatured': isFeatured,
        'isVerified': isVerified,
        'isActive': isActive,
        'tags': tags,
        'isFavorite': isFavorite,
      };

  factory DestinationModel.fromJson(Map<String, dynamic> json) =>
      DestinationModel(
        id: json['id'] as String,
        slug: json['slug']?.toString() ?? '',
        name: json['name'] as String,
        type: json['type']?.toString() ?? '',
        category: json['category'] as String,
        description: json['description'] as String,
        story: json['story']?.toString() ?? '',
        localInsight: json['localInsight']?.toString() ?? '',
        address: json['address']?.toString() ?? '',
        latitude: (json['latitude'] as num).toDouble(),
        longitude: (json['longitude'] as num).toDouble(),
        imageUrl: json['imageUrl']?.toString() ?? '',
        rating: (json['rating'] as num).toDouble(),
        ticketPrice: json['ticketPrice']?.toString() ?? '-',
        openHours: (json['openHours'] ?? json['openingHours'] ?? '-').toString(),
        bestTimeToVisit: json['bestTimeToVisit']?.toString() ?? '',
        recommendedDuration: json['recommendedDuration']?.toString() ?? '',
        culturalValue: (json['culturalValue'] as num?)?.toInt() ?? 0,
        isFeatured: json['isFeatured'] as bool? ?? false,
        isVerified: json['isVerified'] as bool? ?? true,
        isActive: json['isActive'] as bool? ?? true,
        tags: _toStringList(json['tags']),
        isFavorite: json['isFavorite'] as bool? ?? false,
      );

  /// Lenient factory that tolerates incomplete API / seed data.
  factory DestinationModel.fromApiJson(Map<String, dynamic> json) =>
      DestinationModel(
        id: json['id'] as String,
        slug: json['slug']?.toString() ?? '',
        name: json['name'] as String? ?? 'Destinasi tanpa nama',
        type: json['type']?.toString() ?? '',
        category: (json['category'] ?? json['type'] ?? 'Wisata').toString(),
        description: json['description'] as String? ?? '',
        story: json['story']?.toString() ?? '',
        localInsight: json['localInsight']?.toString() ?? '',
        address: json['address']?.toString() ?? '',
        latitude: (json['latitude'] as num?)?.toDouble() ?? 0,
        longitude: (json['longitude'] as num?)?.toDouble() ?? 0,
        imageUrl: json['imageUrl']?.toString() ?? '',
        rating: (json['rating'] as num?)?.toDouble() ?? 0,
        ticketPrice: json['ticketPrice']?.toString() ?? '-',
        openHours: json['openingHours']?.toString() ??
            json['openHours']?.toString() ??
            '-',
        bestTimeToVisit: json['bestTimeToVisit']?.toString() ?? '',
        recommendedDuration: json['recommendedDuration']?.toString() ?? '',
        culturalValue: (json['culturalValue'] as num?)?.toInt() ?? 0,
        isFeatured: json['isFeatured'] as bool? ?? false,
        isVerified: json['isVerified'] as bool? ?? true,
        isActive: json['isActive'] as bool? ?? true,
        tags: _toStringList(json['tags']),
        isFavorite: json['isFavorite'] as bool? ?? false,
      );

  static List<String> _toStringList(Object? value) {
    if (value is List) return value.map((item) => item.toString()).toList();
    if (value is String && value.trim().isNotEmpty) {
      return value
          .split(',')
          .map((item) => item.trim())
          .where((item) => item.isNotEmpty)
          .toList();
    }
    return const <String>[];
  }
}
