class FeedbackModel {
  const FeedbackModel({
    required this.id,
    required this.userEmail,
    required this.userName,
    required this.rating,
    required this.category,
    required this.message,
    required this.suggestion,
    required this.impression,
    required this.createdAt,
    this.appVersion,
    this.deviceInfo = const <String, dynamic>{},
    this.status = 'local_saved',
  });

  final String id;
  final String userEmail;
  final String userName;
  final int rating;
  final String category;
  final String message;
  final String suggestion;
  final String impression;
  final DateTime createdAt;
  final String? appVersion;
  final Map<String, dynamic> deviceInfo;
  final String status;

  FeedbackModel copyWith({
    String? id,
    String? userEmail,
    String? userName,
    int? rating,
    String? category,
    String? message,
    String? suggestion,
    String? impression,
    DateTime? createdAt,
    String? appVersion,
    Map<String, dynamic>? deviceInfo,
    String? status,
  }) {
    return FeedbackModel(
      id: id ?? this.id,
      userEmail: userEmail ?? this.userEmail,
      userName: userName ?? this.userName,
      rating: rating ?? this.rating,
      category: category ?? this.category,
      message: message ?? this.message,
      suggestion: suggestion ?? this.suggestion,
      impression: impression ?? this.impression,
      createdAt: createdAt ?? this.createdAt,
      appVersion: appVersion ?? this.appVersion,
      deviceInfo: deviceInfo ?? this.deviceInfo,
      status: status ?? this.status,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'userEmail': userEmail,
        'userName': userName,
        'name': userName,
        'rating': rating,
        'category': category,
        'type': category,
        'message': message,
        'comment': message,
        'suggestion': suggestion,
        'impression': impression,
        'createdAt': createdAt.toIso8601String(),
        'appVersion': appVersion,
        'deviceInfo': deviceInfo,
        'status': status,
      };

  factory FeedbackModel.fromJson(Map<String, dynamic> json) {
    final suggestion = _string(json['suggestion']);
    final impression = _string(json['impression']);
    final message = _string(
      json['message'],
      fallback: _string(
        json['comment'],
        fallback: [
          if (suggestion.isNotEmpty) 'Saran: $suggestion',
          if (impression.isNotEmpty) 'Kesan: $impression',
        ].join('\n\n'),
      ),
    );

    return FeedbackModel(
      id: _string(json['id']),
      userEmail: _string(json['userEmail'], fallback: 'guest'),
      userName: _string(
        json['userName'],
        fallback: _string(json['name'], fallback: 'Pelancong'),
      ),
      rating: _rating(json['rating']),
      category: _string(
        json['category'],
        fallback: _string(json['type'], fallback: 'GENERAL'),
      ),
      message: message,
      suggestion: suggestion,
      impression: impression,
      createdAt:
          DateTime.tryParse(_string(json['createdAt'])) ?? DateTime.now(),
      appVersion: _nullableString(json['appVersion']),
      deviceInfo: _map(json['deviceInfo']),
      status: _string(json['status'], fallback: _legacyStatus(json)),
    );
  }

  static String _legacyStatus(Map<String, dynamic> json) {
    if (json['synced'] == true) return 'legacy_synced';
    return 'local_saved';
  }

  static Map<String, dynamic> _map(Object? value) {
    if (value is Map) {
      return value.map((key, value) => MapEntry(key.toString(), value));
    }
    return const <String, dynamic>{};
  }

  static String _string(Object? value, {String fallback = ''}) {
    final text = value?.toString();
    if (text == null || text.isEmpty) return fallback;
    return text;
  }

  static String? _nullableString(Object? value) {
    final text = value?.toString();
    if (text == null || text.isEmpty) return null;
    return text;
  }

  static int _int(Object? value, {int fallback = 0}) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? fallback;
  }

  static int _rating(Object? value) {
    final rating = _int(value, fallback: 5);
    if (rating < 1) return 1;
    if (rating > 5) return 5;
    return rating;
  }
}
