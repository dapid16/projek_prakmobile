import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:jogjasplorasi/core/constants/app_constants.dart';
import 'package:jogjasplorasi/data/models/destination.dart';
import 'package:jogjasplorasi/ui/controllers/sensor_controller.dart';

class GlobalSensorController extends GetxController {
  GlobalSensorController() : _sensorController = Get.find<SensorController>();

  static const double _shakeThreshold = 22.0;
  static const double _sideTiltThreshold = 3.6;
  static const Duration _cooldown = Duration(seconds: 8);

  final SensorController _sensorController;

  final RxBool isListening = false.obs;
  final RxBool shakeDetected = false.obs;
  final RxString recommendationMessage = ''.obs;
  final RxString errorMessage = ''.obs;
  final RxDouble lastMagnitude = 0.0.obs;
  final Rxn<DateTime> lastShakeAt = Rxn<DateTime>();
  final Rxn<DateTime> lastTiltAt = Rxn<DateTime>();
  final RxBool isRecommendationVisible = false.obs;
  final RxString recommendationTitle = ''.obs;
  final Rxn<DestinationModel> recommendedDestination = Rxn<DestinationModel>();

  Worker? _accelerometerWorker;
  Worker? _gyroscopeWorker;
  Worker? _errorWorker;

  @override
  void onInit() {
    super.onInit();
    startListening();
  }

  @override
  void onClose() {
    stopListening();
    super.onClose();
  }

  void startListening() {
    if (kIsWeb || isListening.value) return;

    try {
      _sensorController.startSensors();
      _accelerometerWorker ??= ever<List<double>>(
        _sensorController.accelerometerMagnitudes,
        (values) {
          if (values.isEmpty) return;
          handleShake(values.last);
        },
      );
      _gyroscopeWorker ??= ever<double>(
        _sensorController.gyroscopeY,
        _handleGyroscopeTurn,
      );
      _errorWorker ??= ever<String>(
        _sensorController.errorMessage,
        (message) {
          errorMessage.value = message;
        },
      );
      isListening.value = true;
    } catch (_) {
      isListening.value = false;
      errorMessage.value =
          'Sensor rekomendasi belum tersedia di perangkat ini.';
    }
  }

  void stopListening() {
    _accelerometerWorker?.dispose();
    _gyroscopeWorker?.dispose();
    _errorWorker?.dispose();
    _accelerometerWorker = null;
    _gyroscopeWorker = null;
    _errorWorker = null;
    isListening.value = false;
    shakeDetected.value = false;
    clearRecommendation();
  }

  void handleShake(double magnitude) {
    lastMagnitude.value = magnitude;
    if (magnitude < _shakeThreshold) return;
    if (!_ready(lastShakeAt.value)) return;

    lastShakeAt.value = DateTime.now();
    _createRecommendation('Rekomendasi buat hari ini');
  }

  void clearRecommendation() {
    recommendedDestination.value = null;
    recommendationTitle.value = '';
    recommendationMessage.value = '';
    isRecommendationVisible.value = false;
  }

  void clearError() {
    errorMessage.value = '';
  }

  void _handleGyroscopeTurn(double yValue) {
    final sideTurn = yValue.abs();
    final verticalNoise = _sensorController.gyroscopeX.value.abs();
    if (sideTurn < _sideTiltThreshold || verticalNoise > sideTurn * 0.9) {
      return;
    }
    if (!_ready(lastTiltAt.value)) return;

    lastTiltAt.value = DateTime.now();
    _createRecommendation('Kanca Jogja nemu tempat seru');
  }

  bool _ready(DateTime? last) {
    if (isRecommendationVisible.value) return false;
    if (last == null) return true;
    return DateTime.now().difference(last) > _cooldown;
  }

  void _createRecommendation(String title) {
    final destination = _pickDestination();
    if (destination == null) return;

    shakeDetected.value = true;
    recommendationTitle.value = title;
    recommendationMessage.value = destination.name;
    isRecommendationVisible.value = true;
    recommendedDestination.value = destination;
  }

  DestinationModel? _pickDestination() {
    final box = Hive.box<DestinationModel>(AppConstants.destinationsBox);
    final items =
        box.values.where((item) => item.name.trim().isNotEmpty).toList();
    if (items.isEmpty) return null;

    final featured =
        items.where((item) => item.rating >= 4.6 || item.isFavorite).toList();
    final pool = featured.isEmpty ? items : featured;
    return pool[Random().nextInt(pool.length)];
  }
}
