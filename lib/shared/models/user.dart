import 'package:hive/hive.dart';

part 'user.g.dart';

/// Combines the Prisma User + UserProfile + UserPreference models
/// into a single cohesive Hive object.
///
/// TypeId mapping:
///   0 = UserModel
///   3 = UserPreferenceModel (embedded)
@HiveType(typeId: 0)
class UserModel extends HiveObject {
  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.joinedAt,
    this.passwordHash = '',
    this.role = 'USER',
    this.isActive = true,
    this.username,
    this.bio,
    this.avatarUrl,
    this.phone,
    this.birthdate,
    this.quizBestScore = 0,
    this.visitedCount = 0,
    this.preferences,
    this.favoriteDestinationIds = const <String>[],
    this.visitedDestinationIds = const <String>[],
  });

  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String email;

  @HiveField(3)
  final DateTime joinedAt;

  @HiveField(4)
  final String passwordHash;

  @HiveField(5)
  final String role;

  @HiveField(6)
  final bool isActive;

  @HiveField(7)
  final String? username;

  @HiveField(8)
  final String? bio;

  @HiveField(9)
  final String? avatarUrl;

  @HiveField(10)
  final String? phone;

  @HiveField(11)
  final DateTime? birthdate;

  @HiveField(12)
  final int quizBestScore;

  @HiveField(13)
  final int visitedCount;

  @HiveField(14)
  final UserPreferenceModel? preferences;

  @HiveField(15)
  final List<String> favoriteDestinationIds;

  @HiveField(16)
  final List<String> visitedDestinationIds;

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    DateTime? joinedAt,
    String? passwordHash,
    String? role,
    bool? isActive,
    String? username,
    String? bio,
    String? avatarUrl,
    String? phone,
    DateTime? birthdate,
    int? quizBestScore,
    int? visitedCount,
    UserPreferenceModel? preferences,
    List<String>? favoriteDestinationIds,
    List<String>? visitedDestinationIds,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      joinedAt: joinedAt ?? this.joinedAt,
      passwordHash: passwordHash ?? this.passwordHash,
      role: role ?? this.role,
      isActive: isActive ?? this.isActive,
      username: username ?? this.username,
      bio: bio ?? this.bio,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      phone: phone ?? this.phone,
      birthdate: birthdate ?? this.birthdate,
      quizBestScore: quizBestScore ?? this.quizBestScore,
      visitedCount: visitedCount ?? this.visitedCount,
      preferences: preferences ?? this.preferences,
      favoriteDestinationIds: favoriteDestinationIds ?? this.favoriteDestinationIds,
      visitedDestinationIds: visitedDestinationIds ?? this.visitedDestinationIds,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'joinedAt': joinedAt.toIso8601String(),
        'role': role,
        'isActive': isActive,
        'username': username,
        'bio': bio,
        'avatarUrl': avatarUrl,
        'phone': phone,
        'birthdate': birthdate?.toIso8601String(),
        'quizBestScore': quizBestScore,
        'visitedCount': visitedCount,
        'preferences': preferences?.toJson(),
        'favoriteDestinationIds': favoriteDestinationIds,
        'visitedDestinationIds': visitedDestinationIds,
      };

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final profile = json['profile'] as Map<String, dynamic>?;
    return UserModel(
      id: json['id']?.toString() ?? '',
      name: profile?['fullName']?.toString() ??
          json['name']?.toString() ??
          'Pengguna',
      email: json['email']?.toString() ?? '',
      joinedAt: DateTime.tryParse(json['joinedAt']?.toString() ??
              json['createdAt']?.toString() ??
              '') ??
          DateTime.now(),
      passwordHash: json['passwordHash']?.toString() ?? '',
      role: json['role']?.toString() ?? 'USER',
      isActive: json['isActive'] as bool? ?? true,
      username: profile?['username']?.toString() ?? json['username']?.toString(),
      bio: profile?['bio']?.toString() ?? json['bio']?.toString(),
      avatarUrl: profile?['avatarUrl']?.toString() ?? json['avatarUrl']?.toString(),
      phone: profile?['phone']?.toString() ?? json['phone']?.toString(),
      birthdate: _tryParseDate(profile?['birthdate'] ?? json['birthdate']),
      quizBestScore: _toInt(json['quizBestScore']),
      visitedCount: _toInt(json['visitedCount']),
      preferences: json['preferences'] is Map<String, dynamic>
          ? UserPreferenceModel.fromJson(
              json['preferences'] as Map<String, dynamic>)
          : null,
      favoriteDestinationIds: _toStringList(json['favoriteDestinationIds']),
      visitedDestinationIds: _toStringList(json['visitedDestinationIds']),
    );
  }

  static DateTime? _tryParseDate(Object? value) {
    if (value == null) return null;
    if (value is DateTime) return value;
    return DateTime.tryParse(value.toString());
  }

  static int _toInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static List<String> _toStringList(Object? value) {
    if (value is List) return value.map((e) => e.toString()).toList();
    return const <String>[];
  }
}

/// Embedded user preferences – replaces the separate Prisma UserPreference table.
@HiveType(typeId: 3)
class UserPreferenceModel extends HiveObject {
  UserPreferenceModel({
    this.themeMode = 'SYSTEM',
    this.accentColor = 'brown',
    this.language = 'id',
    this.notificationEnabled = true,
    this.recommendationRadiusKm = 25,
    this.preferredCategories = const <String>[],
    this.preferredMoods = const <String>[],
  });

  @HiveField(0)
  final String themeMode;

  @HiveField(1)
  final String accentColor;

  @HiveField(2)
  final String language;

  @HiveField(3)
  final bool notificationEnabled;

  @HiveField(4)
  final int recommendationRadiusKm;

  @HiveField(5)
  final List<String> preferredCategories;

  @HiveField(6)
  final List<String> preferredMoods;

  UserPreferenceModel copyWith({
    String? themeMode,
    String? accentColor,
    String? language,
    bool? notificationEnabled,
    int? recommendationRadiusKm,
    List<String>? preferredCategories,
    List<String>? preferredMoods,
  }) {
    return UserPreferenceModel(
      themeMode: themeMode ?? this.themeMode,
      accentColor: accentColor ?? this.accentColor,
      language: language ?? this.language,
      notificationEnabled: notificationEnabled ?? this.notificationEnabled,
      recommendationRadiusKm: recommendationRadiusKm ?? this.recommendationRadiusKm,
      preferredCategories: preferredCategories ?? this.preferredCategories,
      preferredMoods: preferredMoods ?? this.preferredMoods,
    );
  }

  Map<String, dynamic> toJson() => {
        'themeMode': themeMode,
        'accentColor': accentColor,
        'language': language,
        'notificationEnabled': notificationEnabled,
        'recommendationRadiusKm': recommendationRadiusKm,
        'preferredCategories': preferredCategories,
        'preferredMoods': preferredMoods,
      };

  factory UserPreferenceModel.fromJson(Map<String, dynamic> json) {
    return UserPreferenceModel(
      themeMode: json['themeMode']?.toString() ?? 'SYSTEM',
      accentColor: json['accentColor']?.toString() ?? 'brown',
      language: json['language']?.toString() ?? 'id',
      notificationEnabled: json['notificationEnabled'] as bool? ?? true,
      recommendationRadiusKm: (json['recommendationRadiusKm'] as num?)?.toInt() ?? 25,
      preferredCategories: _toStringList(json['preferredCategories']),
      preferredMoods: _toStringList(json['preferredMoods']),
    );
  }

  static List<String> _toStringList(Object? value) {
    if (value is List) return value.map((e) => e.toString()).toList();
    return const <String>[];
  }
}
