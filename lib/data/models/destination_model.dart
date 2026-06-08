import 'package:hive/hive.dart';

class DestinationModel {
  const DestinationModel({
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
    this.sourceDescription = '',
    this.address = '',
    this.bestTimeToVisit = '',
    this.recommendedDuration = '',
    this.tags = const <String>[],
    this.culturalValue = 3,
    this.isFeatured = false,
    this.isActive = true,
    this.isVerified = true,
    this.isFavorite = false,
  });

  final String id;
  final String slug;
  final String name;
  final String type;
  final String category;
  final String description;
  final String sourceDescription;
  final String story;
  final String localInsight;
  final String address;
  final double latitude;
  final double longitude;
  final String imageUrl;
  final double rating;
  final String ticketPrice;
  final String openHours;
  final String bestTimeToVisit;
  final String recommendedDuration;
  final List<String> tags;
  final int culturalValue;
  final bool isFeatured;
  final bool isActive;
  final bool isVerified;
  final bool isFavorite;

  String get imagePath => imageUrl;
  String get openingHours => openHours;
  String get bestTime => bestTimeToVisit;
  String get duration => recommendedDuration;
  String get insight => localInsight;

  DestinationModel copyWith({
    String? id,
    String? slug,
    String? name,
    String? type,
    String? category,
    String? description,
    String? sourceDescription,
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
    List<String>? tags,
    int? culturalValue,
    bool? isFeatured,
    bool? isActive,
    bool? isVerified,
    bool? isFavorite,
  }) {
    return DestinationModel(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      name: name ?? this.name,
      type: type ?? this.type,
      category: category ?? this.category,
      description: description ?? this.description,
      sourceDescription: sourceDescription ?? this.sourceDescription,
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
      tags: tags ?? this.tags,
      culturalValue: culturalValue ?? this.culturalValue,
      isFeatured: isFeatured ?? this.isFeatured,
      isActive: isActive ?? this.isActive,
      isVerified: isVerified ?? this.isVerified,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'slug': slug,
        'name': name,
        'type': type,
        'category': category,
        'description': description,
        'sourceDescription': sourceDescription,
        'story': story,
        'localInsight': localInsight,
        'insight': localInsight,
        'address': address,
        'latitude': latitude,
        'lat': latitude,
        'longitude': longitude,
        'lng': longitude,
        'imageUrl': imageUrl,
        'imagePath': imageUrl,
        'rating': rating,
        'ticketPrice': ticketPrice,
        'openHours': openHours,
        'openingHours': openHours,
        'bestTimeToVisit': bestTimeToVisit,
        'bestTime': bestTimeToVisit,
        'recommendedDuration': recommendedDuration,
        'duration': recommendedDuration,
        'tags': tags,
        'culturalValue': culturalValue,
        'isFeatured': isFeatured,
        'isActive': isActive,
        'isVerified': isVerified,
        'isFavorite': isFavorite,
      };

  factory DestinationModel.fromJson(Map<String, dynamic> json) {
    final name = _string(json['name'], fallback: 'Destinasi tanpa nama');
    return DestinationModel(
      id: _string(json['id'], fallback: _string(json['slug'], fallback: name)),
      slug: _string(json['slug']),
      name: name,
      type: _string(json['type']),
      category: _string(
        json['category'],
        fallback: _string(json['type'], fallback: 'Wisata'),
      ),
      description: _string(json['description']),
      sourceDescription: _string(json['sourceDescription']),
      story: _string(json['story']),
      localInsight: _string(
        json['localInsight'],
        fallback: _string(json['insight']),
      ),
      address: _string(json['address']),
      latitude: _double(json['latitude'] ?? json['lat']),
      longitude: _double(json['longitude'] ?? json['lng']),
      imageUrl: _string(json['imageUrl'], fallback: _string(json['imagePath'])),
      rating: _double(json['rating']),
      ticketPrice: _string(json['ticketPrice'], fallback: '-'),
      openHours: _string(
        json['openHours'] ?? json['openingHours'],
        fallback: '-',
      ),
      bestTimeToVisit: _string(json['bestTimeToVisit'] ?? json['bestTime']),
      recommendedDuration: _string(
        json['recommendedDuration'] ?? json['duration'],
      ),
      tags: _toStringList(json['tags']),
      culturalValue: _int(json['culturalValue'], fallback: 3),
      isFeatured: _bool(json['isFeatured']),
      isActive: _bool(json['isActive'], fallback: true),
      isVerified: _bool(json['isVerified'], fallback: true),
      isFavorite: _bool(json['isFavorite']),
    );
  }

  factory DestinationModel.fromApiJson(Map<String, dynamic> json) {
    return DestinationModel.fromJson(json);
  }

  static String _string(Object? value, {String fallback = ''}) {
    final text = value?.toString();
    if (text == null || text.isEmpty) return fallback;
    return text;
  }

  static double _double(Object? value, {double fallback = 0}) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? fallback;
  }

  static int _int(Object? value, {int fallback = 0}) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? fallback;
  }

  static bool _bool(Object? value, {bool fallback = false}) {
    if (value is bool) return value;
    if (value is num) return value != 0;
    final text = value?.toString().toLowerCase().trim();
    if (text == 'true' || text == '1' || text == 'yes') return true;
    if (text == 'false' || text == '0' || text == 'no') return false;
    return fallback;
  }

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

class DestinationModelAdapter extends TypeAdapter<DestinationModel> {
  static const _storageMarker = '__destination_model_v2_map__';

  @override
  final int typeId = 1;

  @override
  DestinationModel read(BinaryReader reader) {
    final first = reader.readString();
    if (first == _storageMarker) {
      final raw = reader.readMap();
      return DestinationModel.fromJson(
        raw.map((key, value) => MapEntry(key.toString(), value)),
      );
    }

    return DestinationModel(
      id: first,
      name: reader.readString(),
      category: reader.readString(),
      description: reader.readString(),
      latitude: reader.readDouble(),
      longitude: reader.readDouble(),
      imageUrl: reader.readString(),
      rating: reader.readDouble(),
      ticketPrice: reader.readString(),
      openHours: reader.readString(),
      isFavorite: reader.readBool(),
    );
  }

  @override
  void write(BinaryWriter writer, DestinationModel obj) {
    writer
      ..writeString(_storageMarker)
      ..writeMap(obj.toJson());
  }
}
