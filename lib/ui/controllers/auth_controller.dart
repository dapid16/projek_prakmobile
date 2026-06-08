import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart';

import 'package:jogjasplorasi/core/errors/app_error.dart';
import 'package:jogjasplorasi/data/models/user_model.dart';
import 'package:jogjasplorasi/data/services/auth_service.dart';

class AuthController extends GetxController {
  AuthController(this._authService, this._localAuth);

  final AuthService _authService;
  final LocalAuthentication _localAuth;

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxString successMessage = ''.obs;
  final RxBool isLoginMode = true.obs;
  final RxBool obscurePassword = true.obs;
  final RxBool obscureConfirmPassword = true.obs;
  final Rxn<UserModel> currentUser = Rxn<UserModel>();
  final RxBool isLoggedIn = false.obs;

  @override
  void onInit() {
    super.onInit();
    checkSession();
  }

  Future<bool> checkSession() async {
    try {
      final loggedIn = await _authService.isLoggedIn();
      isLoggedIn.value = loggedIn;
      currentUser.value = loggedIn ? await _authService.getCurrentUser() : null;
      return loggedIn;
    } catch (_) {
      isLoggedIn.value = false;
      currentUser.value = null;
      return false;
    }
  }

  Future<bool> login(String email, String password) async {
    clearMessages();
    isLoading.value = true;

    try {
      final user = await _authService.login(email, password);
      currentUser.value = user;
      isLoggedIn.value = true;
      successMessage.value = 'Berhasil masuk.';
      return true;
    } catch (error) {
      errorMessage.value = humanizeError(error);
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> register(String name, String email, String password) async {
    clearMessages();
    isLoading.value = true;

    try {
      final user = await _authService.register(name, email, password);
      currentUser.value = user;
      isLoggedIn.value = true;
      successMessage.value = 'Akun berhasil dibuat.';
      return true;
    } catch (error) {
      errorMessage.value = humanizeError(error);
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> logout() async {
    clearMessages();
    isLoading.value = true;

    try {
      await _authService.logout();
      currentUser.value = null;
      isLoggedIn.value = false;
      successMessage.value = 'Berhasil keluar.';
      return true;
    } catch (error) {
      errorMessage.value = humanizeError(error);
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> biometricLogin() async {
    clearMessages();

    if (!await _authService.isBiometricEnabled()) {
      errorMessage.value =
          'Kunci aplikasi biometrik belum diaktifkan dari Profil.';
      return false;
    }

    final authorized = await _authenticateWithBiometrics();
    if (!authorized) return false;

    final user = await _authService.restoreSessionWithBiometric();
    if (user == null) {
      errorMessage.value =
          'Sesi biometrik tidak valid atau sudah berakhir. Silakan masuk dengan email dan password.';
      return false;
    }

    currentUser.value = user;
    isLoggedIn.value = true;
    return true;
  }

  void toggleAuthMode() {
    isLoginMode.value = !isLoginMode.value;
    clearMessages();
  }

  void setAuthMode(bool isLogin) {
    if (isLoginMode.value == isLogin) return;
    isLoginMode.value = isLogin;
    clearMessages();
  }

  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }

  void clearMessages() {
    errorMessage.value = '';
    successMessage.value = '';
  }

  Future<bool> _authenticateWithBiometrics() async {
    if (kIsWeb) return false;

    try {
      final available = await _localAuth.canCheckBiometrics &&
          await _localAuth.isDeviceSupported();
      if (!available) return false;

      return _localAuth.authenticate(
        localizedReason: 'Buka JogjaSplorasi dengan biometrik perangkat',
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );
    } on MissingPluginException {
      return false;
    } catch (_) {
      return false;
    }
  }
}
