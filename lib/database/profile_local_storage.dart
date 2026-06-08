import 'dart:typed_data';

import 'package:hive/hive.dart';

import 'package:jogjasplorasi/database/hive_boxes.dart';

class ProfileLocalStorage {
  static const defaultBio = 'Penjelajah Jogja yang suka menemukan cerita baru.';

  Box<dynamic> get _profile => Hive.box<dynamic>(HiveBoxes.profile);

  String? get bio => _profile.get('bio')?.toString();

  Uint8List? get avatarBytes {
    final value = _profile.get('avatarBytes');
    if (value is Uint8List) return value;
    if (value is List<int>) return Uint8List.fromList(value);
    if (value is List) {
      return Uint8List.fromList(value.whereType<int>().toList());
    }
    return null;
  }

  Future<void> saveBio(String bio) {
    return _profile.put('bio', bio);
  }

  Future<void> saveAvatarBytes(Uint8List bytes) {
    return _profile.put('avatarBytes', bytes);
  }

  Future<void> clearAvatar() {
    return _profile.delete('avatarBytes');
  }

  String? bioForEmail(String email) {
    return _profile.get(_bioKey(email))?.toString() ?? bio;
  }

  Uint8List? avatarBytesForEmail(String email) {
    return _bytesFrom(_profile.get(_avatarKey(email))) ?? avatarBytes;
  }

  Future<void> saveBioForEmail(String email, String bio) {
    return _profile.put(_bioKey(email), bio);
  }

  Future<void> saveAvatarBytesForEmail(String email, Uint8List bytes) {
    return _profile.put(_avatarKey(email), bytes);
  }

  Future<void> clearAvatarForEmail(String email) {
    return _profile.delete(_avatarKey(email));
  }

  Future<void> moveProfile({
    required String oldEmail,
    required String newEmail,
  }) async {
    final oldBioKey = _bioKey(oldEmail);
    final oldAvatarKey = _avatarKey(oldEmail);
    final bio = _profile.get(oldBioKey);
    final avatar = _profile.get(oldAvatarKey);

    if (bio != null) {
      await _profile.put(_bioKey(newEmail), bio);
      await _profile.delete(oldBioKey);
    }
    if (avatar != null) {
      await _profile.put(_avatarKey(newEmail), avatar);
      await _profile.delete(oldAvatarKey);
    }
  }

  String _bioKey(String email) => 'bio.${_normalizeEmail(email)}';

  String _avatarKey(String email) => 'avatarBytes.${_normalizeEmail(email)}';

  Uint8List? _bytesFrom(Object? value) {
    if (value is Uint8List) return value;
    if (value is List<int>) return Uint8List.fromList(value);
    if (value is List) {
      return Uint8List.fromList(value.whereType<int>().toList());
    }
    return null;
  }

  String _normalizeEmail(String value) {
    return value.trim().toLowerCase();
  }
}
