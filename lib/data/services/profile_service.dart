import 'dart:typed_data';

import 'package:jogjasplorasi/core/errors/app_error.dart';
import 'package:jogjasplorasi/database/auth_local_storage.dart';
import 'package:jogjasplorasi/database/profile_local_storage.dart';
import 'package:jogjasplorasi/data/models/user_model.dart';
import 'package:jogjasplorasi/data/services/auth_service.dart';

class LocalProfile {
  const LocalProfile({
    required this.user,
    required this.bio,
    required this.avatarBytes,
  });

  final UserModel? user;
  final String bio;
  final Uint8List? avatarBytes;
}

class ProfileService {
  ProfileService({
    required AuthService authService,
    required AuthLocalStorage authLocalStorage,
    required ProfileLocalStorage profileLocalStorage,
  })  : _authService = authService,
        _authLocalStorage = authLocalStorage,
        _profileLocalStorage = profileLocalStorage;

  final AuthService _authService;
  final AuthLocalStorage _authLocalStorage;
  final ProfileLocalStorage _profileLocalStorage;

  Future<LocalProfile> getProfile() async {
    final user = await _authService.getCurrentUser();
    if (user == null) {
      return const LocalProfile(
        user: null,
        bio: ProfileLocalStorage.defaultBio,
        avatarBytes: null,
      );
    }

    return LocalProfile(
      user: user,
      bio: _cleanBio(_profileLocalStorage.bioForEmail(user.email)),
      avatarBytes: _profileLocalStorage.avatarBytesForEmail(user.email),
    );
  }

  Future<UserModel> updateProfile({
    String? name,
    String? bio,
    Uint8List? avatarBytes,
    bool removeAvatar = false,
  }) async {
    final current = await _requireCurrentUser();
    final cleanName = name == null ? current.name : _normalizeName(name);
    if (cleanName.length < 2) {
      throw const AppException('Nama minimal 2 karakter.');
    }

    final updated = current.copyWith(name: cleanName);
    await _authLocalStorage.saveUser(updated);
    await _authService.updateCurrentSession(updated);
    await saveProfile(
      user: updated,
      bio: bio,
      avatarBytes: avatarBytes,
      removeAvatar: removeAvatar,
    );

    return updated;
  }

  Future<UserModel> updateEmail(String email) async {
    final current = await _requireCurrentUser();
    final normalizedEmail = _normalizeEmail(email);
    _validateEmail(normalizedEmail);

    if (normalizedEmail == _normalizeEmail(current.email)) return current;

    final duplicate = _authLocalStorage.userByEmail(normalizedEmail);
    if (duplicate != null && duplicate.id != current.id) {
      throw const AppException('Email sudah digunakan akun lain.');
    }

    final updated = current.copyWith(email: normalizedEmail);
    await _authLocalStorage.deleteUser(current.email);
    await _authLocalStorage.saveUser(updated);
    await _authLocalStorage.moveCredential(
      oldEmail: current.email,
      newEmail: updated.email,
    );
    await _profileLocalStorage.moveProfile(
      oldEmail: current.email,
      newEmail: updated.email,
    );
    await _authService.updateCurrentSession(updated);
    return updated;
  }

  Future<void> saveProfile({
    UserModel? user,
    String? bio,
    Uint8List? avatarBytes,
    bool removeAvatar = false,
  }) async {
    final profileUser = user ?? await _requireCurrentUser();

    if (bio != null) {
      await _profileLocalStorage.saveBioForEmail(
        profileUser.email,
        _cleanBio(bio),
      );
    }
    if (removeAvatar) {
      await _profileLocalStorage.clearAvatarForEmail(profileUser.email);
    } else if (avatarBytes != null) {
      await _profileLocalStorage.saveAvatarBytesForEmail(
        profileUser.email,
        avatarBytes,
      );
    }
  }

  Future<void> syncProfileFromCurrentUser() async {
    final user = await _authService.getCurrentUser();
    if (user == null) return;

    final bio = _profileLocalStorage.bioForEmail(user.email);
    if (bio == null || bio.trim().isEmpty) {
      await _profileLocalStorage.saveBioForEmail(
        user.email,
        ProfileLocalStorage.defaultBio,
      );
    }
  }

  Future<UserModel> _requireCurrentUser() async {
    final user = await _authService.getCurrentUser();
    if (user == null) {
      throw const AppException('Sesi belum aktif. Silakan masuk kembali.');
    }
    return user;
  }

  String _cleanBio(String? value) {
    final bio = value?.trim() ?? '';
    return bio.isEmpty ? ProfileLocalStorage.defaultBio : bio;
  }

  void _validateEmail(String email) {
    final emailOk = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email);
    if (!emailOk) {
      throw const AppException('Email belum sesuai. Coba cek lagi, ya.');
    }
  }

  String _normalizeEmail(String value) {
    return value.trim().toLowerCase();
  }

  String _normalizeName(String value) {
    return value.trim().replaceAll(RegExp(r'\s+'), ' ');
  }
}
