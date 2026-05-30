import 'dart:convert';
import 'dart:math';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../core/constants/app_constants.dart';
import '../shared/models/destination.dart';
import '../shared/models/itinerary.dart';
import '../shared/models/quiz_models.dart';
import '../shared/models/user.dart';

/// Initialises Hive with AES encryption and registers every TypeAdapter.
///
/// TypeId registry (must remain stable across app versions):
///   0  = UserModel
///   1  = DestinationModel
///   2  = QuizScoreModel
///   3  = UserPreferenceModel
///   4  = QuizQuestionModel
///   5  = QuizOptionModel
///   6  = QuizAttemptModel
///   7  = QuizAttemptAnswerModel
///   8  = ItineraryModel
///   9  = ItineraryStopModel
///   10 = AiConversationModel
///   11 = AiMessageModel
///   12 = FeedbackModel
///   13 = DestinationReviewModel
abstract final class HiveInit {
  static const _secureStorage = FlutterSecureStorage();
  static const _hiveKeyStorageKey = 'hive_aes_key';

  static Future<void> initialize() async {
    await Hive.initFlutter();

    // ── Register all adapters (idempotent via isAdapterRegistered) ──
    _registerIfAbsent(0, UserModelAdapter());
    _registerIfAbsent(1, DestinationModelAdapter());
    _registerIfAbsent(2, QuizScoreModelAdapter());
    _registerIfAbsent(3, UserPreferenceModelAdapter());
    _registerIfAbsent(4, QuizQuestionModelAdapter());
    _registerIfAbsent(5, QuizOptionModelAdapter());
    _registerIfAbsent(6, QuizAttemptModelAdapter());
    _registerIfAbsent(7, QuizAttemptAnswerModelAdapter());
    _registerIfAbsent(8, ItineraryModelAdapter());
    _registerIfAbsent(9, ItineraryStopModelAdapter());
    _registerIfAbsent(10, AiConversationModelAdapter());
    _registerIfAbsent(11, AiMessageModelAdapter());
    _registerIfAbsent(12, FeedbackModelAdapter());
    _registerIfAbsent(13, DestinationReviewModelAdapter());

    final cipher = HiveAesCipher(await _readOrCreateHiveKey());

    // ── Open all encrypted boxes ──
    await _openEncryptedBox<UserModel>(AppConstants.usersBox, cipher);
    await _openEncryptedBox<DestinationModel>(
      AppConstants.destinationsBox,
      cipher,
    );
    await _openEncryptedBox<QuizScoreModel>(
      AppConstants.quizScoresBox,
      cipher,
    );
    await _openEncryptedBox<QuizQuestionModel>(
      AppConstants.quizQuestionsBox,
      cipher,
    );
    await _openEncryptedBox<QuizAttemptModel>(
      AppConstants.quizAttemptsBox,
      cipher,
    );
    await _openEncryptedBox<ItineraryModel>(
      AppConstants.itinerariesBox,
      cipher,
    );
    await _openEncryptedBox<AiConversationModel>(
      AppConstants.aiConversationsBox,
      cipher,
    );
    await _openEncryptedBox<FeedbackModel>(
      AppConstants.feedbackBox,
      cipher,
    );
    await _openEncryptedBox<DestinationReviewModel>(
      AppConstants.reviewsBox,
      cipher,
    );
  }

  // ── Helpers ──

  static void _registerIfAbsent<T>(int typeId, TypeAdapter<T> adapter) {
    if (!Hive.isAdapterRegistered(typeId)) {
      Hive.registerAdapter(adapter);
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

  static Future<Box<T>> _openEncryptedBox<T>(
    String name,
    HiveCipher cipher,
  ) async {
    try {
      return await Hive.openBox<T>(name, encryptionCipher: cipher);
    } catch (_) {
      await Hive.deleteBoxFromDisk(name);
      return Hive.openBox<T>(name, encryptionCipher: cipher);
    }
  }
}
