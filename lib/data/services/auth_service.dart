import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:jogjasplorasi/core/constants/api_constants.dart';
import 'package:jogjasplorasi/core/constants/app_constants.dart';
import 'package:jogjasplorasi/core/errors/app_error.dart';
import 'package:jogjasplorasi/database/auth_local_storage.dart';
import 'package:jogjasplorasi/data/models/user_model.dart';

class AuthService {
  AuthService({
    required AuthLocalStorage localStorage,
    required FlutterSecureStorage secureStorage,
    required SharedPreferences prefs,
  })  : _localStorage = localStorage,
        _secureStorage = secureStorage,
        _prefs = prefs;

  final AuthLocalStorage _localStorage;
  final FlutterSecureStorage _secureStorage;
  final SharedPreferences _prefs;

  Future<UserModel> register(
    String name,
    String email,
    String password,
  ) async {
    _validateRegistration(name, email, password);

    final normalizedEmail = _normalizeEmail(email);
    final normalizedName = _normalizeName(name);
    final duplicateName = _localStorage.userByName(normalizedName);
    final existing = _localStorage.userByEmail(normalizedEmail);

    if (duplicateName != null &&
        _normalizeEmail(duplicateName.email) != normalizedEmail) {
      throw const AppException('Nama pengguna sudah dipakai.');
    }

    final passwordHash = _hashPassword(normalizedEmail, password);
    if (existing != null) {
      if (_localStorage.hasCredential(normalizedEmail)) {
        throw const AppException(
          'Email sudah terdaftar. Silakan masuk dengan akun tersebut.',
        );
      }

      final updated = existing.copyWith(
        name: normalizedName,
        email: normalizedEmail,
      );
      await _localStorage.saveUser(updated);
      await _localStorage.saveCredential(
        email: normalizedEmail,
        passwordHash: passwordHash,
      );
      await updateCurrentSession(updated);
      return updated;
    }

    final user = UserModel(
      id: 'local_${sha1.convert(utf8.encode(normalizedEmail))}',
      name: normalizedName,
      email: normalizedEmail,
      joinedAt: DateTime.now(),
    );

    await _localStorage.saveUser(user);
    await _localStorage.saveCredential(
      email: normalizedEmail,
      passwordHash: passwordHash,
    );
    await updateCurrentSession(user);
    return user;
  }

  Future<UserModel> login(String email, String password) async {
    _validateLogin(email, password);

    final normalizedEmail = _normalizeEmail(email);
    final user = _localStorage.userByEmail(normalizedEmail);
    if (user == null) {
      throw const AppException('Email atau password belum cocok.');
    }

    final storedHash = _localStorage.passwordHashForEmail(normalizedEmail);
    if (storedHash == null || storedHash.isEmpty) {
      throw const AppException(
        'Akun ini belum punya password lokal. Daftar ulang dengan email yang sama untuk mengaktifkannya.',
      );
    }

    final submittedHash = _hashPassword(normalizedEmail, password);
    if (storedHash != submittedHash) {
      throw const AppException('Email atau password belum cocok.');
    }

    await updateCurrentSession(user);
    return user;
  }

  Future<void> logout() async {
    await clearAuthSession(preserveBiometricUser: await isBiometricEnabled());
  }

  Future<UserModel?> getCurrentUser() async {
    return _localStorage.currentUser();
  }

  Future<bool> isLoggedIn() async {
    final email = _localStorage.currentUserEmail;
    if (email == null) return false;

    final expiresAt = _localStorage.sessionExpiresAt;
    if (expiresAt != null && expiresAt.isBefore(DateTime.now())) {
      await clearAuthSession(preserveBiometricUser: false);
      return false;
    }

    final user = _localStorage.userByEmail(email);
    if (user == null) {
      await clearAuthSession(preserveBiometricUser: false);
      return false;
    }

    await _prefs.setString(AppConstants.currentUserKey, user.email);
    return true;
  }

  Future<void> updateCurrentSession(
    UserModel user, {
    String? token,
    DateTime? expiresAt,
  }) async {
    final sessionToken = token ?? _createLocalToken(user.email);
    final sessionExpiresAt =
        expiresAt ?? DateTime.now().add(const Duration(days: 365));

    await _localStorage.saveSession(
      userEmail: user.email,
      token: sessionToken,
      expiresAt: sessionExpiresAt,
    );
    await _secureStorage.write(
      key: ApiConstants.authTokenKey,
      value: sessionToken,
    );
    await _secureStorage.write(
        key: AppConstants.sessionKey, value: sessionToken);
    await _secureStorage.write(
      key: AppConstants.sessionHashKey,
      value: sha256.convert(utf8.encode(sessionToken)).toString(),
    );
    await _secureStorage.write(
      key: AppConstants.sessionUserKey,
      value: user.email,
    );
    await _secureStorage.write(
      key: AppConstants.sessionExpiryKey,
      value: sessionExpiresAt.toIso8601String(),
    );
    await _prefs.setString(AppConstants.currentUserKey, user.email);
  }

  Future<void> clearAuthSession({required bool preserveBiometricUser}) async {
    await _localStorage.clearSession();
    await _secureStorage.delete(key: ApiConstants.authTokenKey);
    await _secureStorage.delete(key: AppConstants.sessionKey);
    await _secureStorage.delete(key: AppConstants.sessionHashKey);
    await _secureStorage.delete(key: AppConstants.sessionUserKey);
    await _secureStorage.delete(key: AppConstants.sessionExpiryKey);
    if (!preserveBiometricUser) {
      await _prefs.remove(AppConstants.currentUserKey);
    }
  }

  Future<bool> hasStoredToken() async {
    final token = await _secureStorage.read(key: ApiConstants.authTokenKey);
    return token != null && token.isNotEmpty && await isLoggedIn();
  }

  Future<bool> isBiometricEnabled() async {
    return _prefs.getBool(AppConstants.biometricEnabledKey) ?? false;
  }

  Future<void> setBiometricEnabled(bool enabled) async {
    await _prefs.setBool(AppConstants.biometricEnabledKey, enabled);
  }

  Future<UserModel?> restoreSessionWithBiometric() async {
    if (!await isBiometricEnabled()) return null;

    if (await isLoggedIn()) return getCurrentUser();

    final email = _prefs.getString(AppConstants.currentUserKey);
    if (email == null || email.isEmpty) return null;

    final user = _localStorage.userByEmail(email);
    if (user == null) return null;

    await updateCurrentSession(user);
    return user;
  }

  String _hashPassword(String email, String password) {
    final bytes = utf8.encode('${_normalizeEmail(email)}:$password');
    return sha256.convert(bytes).toString();
  }

  String _createLocalToken(String email) {
    final now = DateTime.now().microsecondsSinceEpoch;
    final seed = '${_normalizeEmail(email)}:$now';
    return 'local_${sha256.convert(utf8.encode(seed))}';
  }

  void _validateRegistration(String name, String email, String password) {
    if (_normalizeName(name).length < 2) {
      throw const AppException('Nama minimal 2 karakter.');
    }
    _validateLogin(email, password);
    if (password.length < 8) {
      throw const AppException('Password minimal 8 karakter.');
    }
  }

  void _validateLogin(String email, String password) {
    final emailOk =
        RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(_normalizeEmail(email));
    if (!emailOk) throw const AppException('Email tidak valid.');
    if (password.isEmpty) throw const AppException('Password wajib diisi.');
  }

  String _normalizeEmail(String value) {
    return value.trim().toLowerCase();
  }

  String _normalizeName(String value) {
    return value.trim().replaceAll(RegExp(r'\s+'), ' ');
  }
}
