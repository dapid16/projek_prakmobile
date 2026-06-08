import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:jogjasplorasi/core/constants/app_constants.dart';
import 'package:jogjasplorasi/core/errors/app_error.dart';
import 'package:jogjasplorasi/database/quiz_local_storage.dart';
import 'package:jogjasplorasi/data/models/destination.dart';
import 'package:jogjasplorasi/data/models/user.dart';
import 'package:jogjasplorasi/data/services/auth_service.dart';
import 'package:jogjasplorasi/data/services/profile_service.dart';

class ProfileController extends GetxController {
  ProfileController(this._profileService, this._authService);

  final ProfileService _profileService;
  final AuthService _authService;

  final RxBool isLoading = false.obs;
  final RxBool isSaving = false.obs;
  final RxString errorMessage = ''.obs;
  final RxString successMessage = ''.obs;
  final Rxn<UserModel> currentUser = Rxn<UserModel>();
  final RxString name = ''.obs;
  final RxString email = ''.obs;
  final RxString bio = ''.obs;
  final Rxn<Uint8List> avatarBytes = Rxn<Uint8List>();
  final RxInt favoriteCount = 0.obs;
  final RxInt destinationCount = 0.obs;
  final RxInt bestQuizScore = 0.obs;
  final RxBool biometricEnabled = false.obs;

  ValueListenable<Box<DestinationModel>>? _destinationsListenable;
  ValueListenable<Box<QuizScoreModel>>? _quizScoresListenable;
  Future<void>? _loadProfileFuture;

  @override
  void onInit() {
    super.onInit();
    _bindLocalStats();
    loadProfile();
  }

  @override
  void onClose() {
    _destinationsListenable?.removeListener(_loadLocalStats);
    _quizScoresListenable?.removeListener(_loadLocalStats);
    super.onClose();
  }

  Future<void> loadProfile() {
    if (isLoading.value) return _loadProfileFuture ?? Future<void>.value();
    _loadProfileFuture = _loadProfile();
    return _loadProfileFuture!;
  }

  Future<void> _loadProfile() async {
    if (isLoading.value) return;

    isLoading.value = true;
    clearMessages();

    try {
      final profile = await _profileService.getProfile();
      final user = profile.user ?? await _authService.getCurrentUser();
      _applyProfile(profile, user);
      _loadLocalStats();
      biometricEnabled.value = await _authService.isBiometricEnabled();
    } catch (error) {
      errorMessage.value = humanizeError(error);
    } finally {
      isLoading.value = false;
      _loadProfileFuture = null;
    }
  }

  Future<void> refreshProfile() => loadProfile();

  Future<bool> updateProfile({
    required String name,
    required String email,
    required String bio,
    Uint8List? avatarBytes,
    bool removeAvatar = false,
  }) async {
    clearMessages();

    final cleanName = name.trim();
    final cleanEmail = email.trim().toLowerCase();
    final cleanBio = bio.trim();
    if (cleanName.length < 2) {
      errorMessage.value = 'Nama minimal 2 karakter.';
      return false;
    }
    if (!_isValidEmail(cleanEmail)) {
      errorMessage.value = 'Email belum sesuai. Coba cek lagi, ya.';
      return false;
    }

    final user = currentUser.value ?? await _authService.getCurrentUser();
    if (user == null) {
      errorMessage.value = 'Sesi belum aktif. Silakan masuk kembali.';
      return false;
    }

    isSaving.value = true;
    try {
      if (cleanEmail != user.email.toLowerCase()) {
        await _profileService.updateEmail(cleanEmail);
      }

      await _profileService.updateProfile(
        name: cleanName,
        bio: cleanBio,
        avatarBytes: avatarBytes,
        removeAvatar: removeAvatar,
      );
      await loadProfile();
      successMessage.value = 'Profil berhasil diperbarui di perangkat ini.';
      return true;
    } catch (error) {
      errorMessage.value = humanizeError(error);
      return false;
    } finally {
      isSaving.value = false;
    }
  }

  Future<bool> updateEmail(String value) async {
    clearMessages();

    final cleanEmail = value.trim().toLowerCase();
    if (!_isValidEmail(cleanEmail)) {
      errorMessage.value = 'Email belum sesuai. Coba cek lagi, ya.';
      return false;
    }

    isSaving.value = true;
    try {
      await _profileService.updateEmail(cleanEmail);
      await loadProfile();
      successMessage.value = 'Email berhasil diperbarui di perangkat ini.';
      return true;
    } catch (error) {
      errorMessage.value = humanizeError(error);
      return false;
    } finally {
      isSaving.value = false;
    }
  }

  Future<bool> updateAvatar(Uint8List? bytes) async {
    clearMessages();

    isSaving.value = true;
    try {
      await _profileService.saveProfile(
        avatarBytes: bytes,
        removeAvatar: bytes == null,
      );
      await loadProfile();
      successMessage.value =
          'Foto profil berhasil diperbarui di perangkat ini.';
      return true;
    } catch (error) {
      errorMessage.value = humanizeError(error);
      return false;
    } finally {
      isSaving.value = false;
    }
  }

  Future<void> setBiometricEnabled(bool enabled) async {
    await _authService.setBiometricEnabled(enabled);
    biometricEnabled.value = enabled;
  }

  void clearMessages() {
    errorMessage.value = '';
    successMessage.value = '';
  }

  void _applyProfile(LocalProfile profile, UserModel? user) {
    currentUser.value = user;
    name.value = user?.name ?? '';
    email.value = user?.email ?? '';
    bio.value = profile.bio;
    avatarBytes.value = profile.avatarBytes;
  }

  void _bindLocalStats() {
    _loadLocalStats();
    _destinationsListenable =
        Hive.box<DestinationModel>(AppConstants.destinationsBox).listenable()
          ..addListener(_loadLocalStats);
    _quizScoresListenable = Hive.box<QuizScoreModel>(AppConstants.quizScoresBox)
        .listenable()
      ..addListener(_loadLocalStats);
  }

  void _loadLocalStats() {
    try {
      final destinations =
          Hive.box<DestinationModel>(AppConstants.destinationsBox)
              .values
              .toList();
      final quizScores =
          Hive.box<QuizScoreModel>(AppConstants.quizScoresBox).values.toList();

      favoriteCount.value =
          destinations.where((item) => item.isFavorite).length;
      destinationCount.value = destinations.length;
      bestQuizScore.value = quizScores.isEmpty
          ? (currentUser.value?.quizBestScore ?? 0)
          : quizScores
              .map((item) => item.score)
              .reduce((a, b) => a > b ? a : b);
    } catch (_) {
      favoriteCount.value = 0;
      destinationCount.value = 0;
      bestQuizScore.value = currentUser.value?.quizBestScore ?? 0;
    }
  }

  bool _isValidEmail(String value) {
    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value);
  }
}
