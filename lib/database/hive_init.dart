import 'dart:convert';
import 'dart:math';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:jogjasplorasi/data/models/destination_model.dart';
import 'package:jogjasplorasi/data/models/quiz_question_model.dart';
import 'package:jogjasplorasi/data/models/user.dart';
import 'package:jogjasplorasi/database/hive_boxes.dart';
import 'package:jogjasplorasi/database/quiz_local_storage.dart';

abstract final class HiveInit {
  static const _secureStorage = FlutterSecureStorage();
  static const _hiveKeyStorageKey = 'hive_aes_key';

  static Future<void> init() async {
    await Hive.initFlutter();
    _registerAdapters();

    final cipher = HiveAesCipher(await _readOrCreateHiveKey());

    await Future.wait(<Future<void>>[
      _openEncryptedBox<UserModel>(HiveBoxes.users, cipher),
      _openEncryptedBox<DestinationModel>(HiveBoxes.destinations, cipher),
      _openEncryptedBox<QuizQuestionModel>(HiveBoxes.quizQuestions, cipher),
      _openEncryptedBox<QuizScoreModel>(HiveBoxes.quizResults, cipher),
      _openEncryptedBox<dynamic>(HiveBoxes.currentSession, cipher),
      _openEncryptedBox<dynamic>(HiveBoxes.favorites, cipher),
      _openEncryptedBox<dynamic>(HiveBoxes.profile, cipher),
      _openEncryptedBox<dynamic>(HiveBoxes.feedback, cipher),
      _openEncryptedBox<dynamic>(HiveBoxes.settings, cipher),
      _openEncryptedBox<dynamic>(HiveBoxes.cache, cipher),
    ]);
  }

  static Future<void> initialize() => init();

  static void _registerAdapters() {
    _registerAdapter(0, UserModelAdapter());
    _registerAdapter(1, DestinationModelAdapter());
    _registerAdapter(2, QuizScoreAdapter());
    _registerAdapter(3, QuizOptionModelAdapter());
    _registerAdapter(4, QuizQuestionModelAdapter());
  }

  static void _registerAdapter<T>(int typeId, TypeAdapter<T> adapter) {
    if (!Hive.isAdapterRegistered(typeId)) {
      Hive.registerAdapter<T>(adapter);
    }
  }

  static Future<List<int>> _readOrCreateHiveKey() async {
    final stored = await _secureStorage.read(key: _hiveKeyStorageKey);
    if (stored != null) return base64Url.decode(stored);

    final random = Random.secure();
    final key = List<int>.generate(32, (_) => random.nextInt(256));
    await _secureStorage.write(
      key: _hiveKeyStorageKey,
      value: base64UrlEncode(key),
    );
    return key;
  }

  static Future<void> _openEncryptedBox<T>(
    String name,
    HiveCipher cipher,
  ) async {
    if (Hive.isBoxOpen(name)) return;
    await Hive.openBox<T>(name, encryptionCipher: cipher);
  }
}
