import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:sensors_plus/sensors_plus.dart';

class SensorController extends GetxController {
  final RxBool isAccelerometerActive = false.obs;
  final RxBool isGyroscopeActive = false.obs;
  final RxString errorMessage = ''.obs;
  final RxDouble accelerometerX = 0.0.obs;
  final RxDouble accelerometerY = 0.0.obs;
  final RxDouble accelerometerZ = 0.0.obs;
  final RxDouble gyroscopeX = 0.0.obs;
  final RxDouble gyroscopeY = 0.0.obs;
  final RxDouble gyroscopeZ = 0.0.obs;
  final RxList<double> accelerometerMagnitudes = <double>[].obs;

  StreamSubscription<AccelerometerEvent>? _accelerometerSubscription;
  StreamSubscription<GyroscopeEvent>? _gyroscopeSubscription;

  bool get isLive =>
      !kIsWeb && isAccelerometerActive.value && isGyroscopeActive.value;

  String get accelerometerLabel => _axisLabel(
        accelerometerX.value,
        accelerometerY.value,
        accelerometerZ.value,
      );

  String get gyroscopeLabel => _axisLabel(
        gyroscopeX.value,
        gyroscopeY.value,
        gyroscopeZ.value,
      );

  List<double> get graphValues {
    if (accelerometerMagnitudes.isEmpty) {
      return const <double>[9.4, 9.7, 9.2, 10.1, 9.6, 9.9, 9.5];
    }
    return accelerometerMagnitudes.toList(growable: false);
  }

  @override
  void onInit() {
    super.onInit();
    startSensors();
  }

  @override
  void onClose() {
    unawaited(stopSensors());
    super.onClose();
  }

  void startSensors() {
    startAccelerometer();
    startGyroscope();
  }

  Future<void> stopSensors() async {
    await stopAccelerometer();
    await stopGyroscope();
  }

  void startAccelerometer() {
    if (kIsWeb || _accelerometerSubscription != null) return;

    try {
      _accelerometerSubscription = accelerometerEventStream().listen(
        _handleAccelerometerEvent,
        onError: (Object _) {
          isAccelerometerActive.value = false;
          errorMessage.value = 'Accelerometer belum tersedia di perangkat ini.';
        },
        onDone: () {
          isAccelerometerActive.value = false;
        },
      );
    } catch (_) {
      isAccelerometerActive.value = false;
      errorMessage.value = 'Accelerometer belum tersedia di perangkat ini.';
    }
  }

  Future<void> stopAccelerometer() async {
    await _accelerometerSubscription?.cancel();
    _accelerometerSubscription = null;
    isAccelerometerActive.value = false;
  }

  void startGyroscope() {
    if (kIsWeb || _gyroscopeSubscription != null) return;

    try {
      _gyroscopeSubscription = gyroscopeEventStream().listen(
        _handleGyroscopeEvent,
        onError: (Object _) {
          isGyroscopeActive.value = false;
          errorMessage.value = 'Gyroscope belum tersedia di perangkat ini.';
        },
        onDone: () {
          isGyroscopeActive.value = false;
        },
      );
    } catch (_) {
      isGyroscopeActive.value = false;
      errorMessage.value = 'Gyroscope belum tersedia di perangkat ini.';
    }
  }

  Future<void> stopGyroscope() async {
    await _gyroscopeSubscription?.cancel();
    _gyroscopeSubscription = null;
    isGyroscopeActive.value = false;
  }

  void clearError() {
    errorMessage.value = '';
  }

  void resetValues() {
    accelerometerX.value = 0;
    accelerometerY.value = 0;
    accelerometerZ.value = 0;
    gyroscopeX.value = 0;
    gyroscopeY.value = 0;
    gyroscopeZ.value = 0;
    accelerometerMagnitudes.clear();
  }

  void _handleAccelerometerEvent(AccelerometerEvent event) {
    clearError();
    isAccelerometerActive.value = true;
    accelerometerX.value = event.x;
    accelerometerY.value = event.y;
    accelerometerZ.value = event.z;

    final magnitude = sqrt(
      event.x * event.x + event.y * event.y + event.z * event.z,
    );
    accelerometerMagnitudes.add(magnitude);
    if (accelerometerMagnitudes.length > 28) {
      accelerometerMagnitudes.removeAt(0);
    }
  }

  void _handleGyroscopeEvent(GyroscopeEvent event) {
    clearError();
    isGyroscopeActive.value = true;
    gyroscopeX.value = event.x;
    gyroscopeY.value = event.y;
    gyroscopeZ.value = event.z;
  }

  String _axisLabel(double x, double y, double z) {
    return '${x.toStringAsFixed(2)}  ${y.toStringAsFixed(2)}  ${z.toStringAsFixed(2)}';
  }
}
