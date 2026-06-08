import 'package:hive/hive.dart';

import 'package:jogjasplorasi/data/models/user.dart';
import 'package:jogjasplorasi/database/hive_boxes.dart';

class AuthLocalStorage {
  Box<UserModel> get _users => Hive.box<UserModel>(HiveBoxes.users);
  Box<dynamic> get _session => Hive.box<dynamic>(HiveBoxes.currentSession);
  Box<dynamic> get _settings => Hive.box<dynamic>(HiveBoxes.settings);

  Future<void> saveUser(UserModel user) {
    return _users.put(_normalizeEmail(user.email), user);
  }

  UserModel? userByEmail(String email) {
    final normalized = _normalizeEmail(email);
    final direct = _users.get(normalized) ?? _users.get(email);
    if (direct != null) return direct;

    for (final user in _users.values) {
      if (_normalizeEmail(user.email) == normalized) return user;
    }
    return null;
  }

  UserModel? userByName(String name) {
    final normalized = _normalizeName(name);
    if (normalized.isEmpty) return null;

    for (final user in _users.values) {
      if (_normalizeName(user.name) == normalized) return user;
    }
    return null;
  }

  UserModel? currentUser() {
    final email = _session.get('currentUserEmail')?.toString();
    if (email == null || email.isEmpty) return null;
    return userByEmail(email);
  }

  String? get currentUserEmail {
    final email = _session.get('currentUserEmail')?.toString();
    if (email == null || email.isEmpty) return null;
    return _normalizeEmail(email);
  }

  String? get sessionToken {
    final token = _session.get('token')?.toString();
    if (token == null || token.isEmpty) return null;
    return token;
  }

  DateTime? get sessionExpiresAt {
    return DateTime.tryParse(_session.get('expiresAt')?.toString() ?? '');
  }

  Future<void> saveSession({
    required String userEmail,
    String? token,
    DateTime? expiresAt,
  }) async {
    await _session.put('currentUserEmail', _normalizeEmail(userEmail));
    if (token != null) await _session.put('token', token);
    if (expiresAt != null) {
      await _session.put('expiresAt', expiresAt.toIso8601String());
    }
  }

  Future<void> clearSession() {
    return _session.clear();
  }

  Future<void> deleteUser(String email) async {
    final normalized = _normalizeEmail(email);
    final keys = _users.keys
        .where((key) => _normalizeEmail(key.toString()) == normalized)
        .toList(growable: false);

    if (keys.isEmpty) {
      await _users.delete(normalized);
      return;
    }

    for (final key in keys) {
      await _users.delete(key);
    }
  }

  Future<void> saveCredential({
    required String email,
    required String passwordHash,
  }) {
    return _settings.put(_credentialKey(email), <String, dynamic>{
      'email': _normalizeEmail(email),
      'passwordHash': passwordHash,
      'updatedAt': DateTime.now().toIso8601String(),
    });
  }

  String? passwordHashForEmail(String email) {
    final raw = _settings.get(_credentialKey(email));
    if (raw is Map) {
      return raw['passwordHash']?.toString();
    }
    return null;
  }

  bool hasCredential(String email) {
    final hash = passwordHashForEmail(email);
    return hash != null && hash.isNotEmpty;
  }

  Future<void> moveCredential({
    required String oldEmail,
    required String newEmail,
  }) async {
    final oldKey = _credentialKey(oldEmail);
    final raw = _settings.get(oldKey);
    if (raw == null) return;

    await _settings.put(
        _credentialKey(newEmail),
        raw is Map
            ? <String, dynamic>{
                ...raw.map((key, value) => MapEntry(key.toString(), value)),
                'email': _normalizeEmail(newEmail),
                'updatedAt': DateTime.now().toIso8601String(),
              }
            : raw);
    await _settings.delete(oldKey);
  }

  String _credentialKey(String email) {
    return 'auth.credential.${_normalizeEmail(email)}';
  }

  String _normalizeEmail(String value) {
    return value.trim().toLowerCase();
  }

  String _normalizeName(String value) {
    return value.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
  }
}
