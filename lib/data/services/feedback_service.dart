import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:jogjasplorasi/database/auth_local_storage.dart';
import 'package:jogjasplorasi/database/feedback_local_storage.dart';
import 'package:jogjasplorasi/data/models/feedback_model.dart';

class FeedbackService {
  FeedbackService({
    required FeedbackLocalStorage feedbackLocalStorage,
    required AuthLocalStorage authLocalStorage,
    SharedPreferences? prefs,
  })  : _feedbackLocalStorage = feedbackLocalStorage,
        _authLocalStorage = authLocalStorage,
        _prefs = prefs;

  static const _legacyStorageKey = 'tpm_feedback_entries';

  final FeedbackLocalStorage _feedbackLocalStorage;
  final AuthLocalStorage _authLocalStorage;
  final SharedPreferences? _prefs;

  Future<void> submitFeedback({
    required int rating,
    required String suggestion,
    required String impression,
    String category = 'GENERAL',
    String? message,
    String? appVersion,
    Map<String, dynamic> deviceInfo = const <String, dynamic>{},
  }) async {
    final owner = _currentOwner();
    final cleanSuggestion = suggestion.trim();
    final cleanImpression = impression.trim();
    final cleanMessage = message?.trim().isNotEmpty == true
        ? message!.trim()
        : 'Saran: $cleanSuggestion\n\nKesan: $cleanImpression';
    final createdAt = DateTime.now();

    final entry = FeedbackModel(
      id: _localId(owner.email, createdAt, cleanMessage),
      userEmail: owner.email,
      userName: owner.name,
      rating: _rating(rating),
      category: category.trim().isEmpty ? 'GENERAL' : category.trim(),
      message: cleanMessage,
      suggestion: cleanSuggestion,
      impression: cleanImpression,
      createdAt: createdAt,
      appVersion: appVersion,
      deviceInfo: deviceInfo,
      status: 'local_saved',
    );

    await _feedbackLocalStorage.saveEntry(entry);
  }

  Future<List<FeedbackModel>> getFeedbackHistory() async {
    await _migrateLegacyEntries();
    final owner = _currentOwner();
    return _feedbackLocalStorage
        .getEntries()
        .where((entry) => entry.userEmail == owner.email)
        .toList();
  }

  Future<void> deleteFeedback(String id) {
    return _feedbackLocalStorage.deleteEntry(id);
  }

  Future<void> clearFeedbackHistory() async {
    final history = await getFeedbackHistory();
    for (final entry in history) {
      await deleteFeedback(entry.id);
    }
  }

  Future<void> _migrateLegacyEntries() async {
    final prefs = _prefs;
    if (prefs == null) return;

    final raw = prefs.getString(_legacyStorageKey);
    if (raw == null || raw.isEmpty) return;

    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) {
        await prefs.remove(_legacyStorageKey);
        return;
      }

      final owner = _currentOwner();
      for (final item in decoded) {
        if (item is! Map) continue;
        final json = item.map((key, value) => MapEntry(key.toString(), value));
        final model = FeedbackModel.fromJson(json);
        final id = model.id.isNotEmpty
            ? model.id
            : _localId(owner.email, model.createdAt, model.message);
        await _feedbackLocalStorage.saveEntry(
          model.copyWith(
            id: id,
            userEmail:
                model.userEmail == 'guest' ? owner.email : model.userEmail,
            userName:
                model.userName.trim().isEmpty ? owner.name : model.userName,
          ),
        );
      }
    } finally {
      await prefs.remove(_legacyStorageKey);
    }
  }

  _FeedbackOwner _currentOwner() {
    final user = _authLocalStorage.currentUser();
    final email = user?.email ?? _authLocalStorage.currentUserEmail ?? 'guest';
    final name =
        user?.name.trim().isNotEmpty == true ? user!.name.trim() : 'Pelancong';
    return _FeedbackOwner(email: email.trim().toLowerCase(), name: name);
  }

  String _localId(String ownerEmail, DateTime createdAt, String message) {
    final input = '$ownerEmail:${createdAt.toIso8601String()}:$message';
    return 'feedback_${sha1.convert(utf8.encode(input))}';
  }

  int _rating(int value) {
    if (value < 1) return 1;
    if (value > 5) return 5;
    return value;
  }
}

class _FeedbackOwner {
  const _FeedbackOwner({required this.email, required this.name});

  final String email;
  final String name;
}
