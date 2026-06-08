import 'dart:developer' as developer;
import 'dart:math';

import 'package:hive/hive.dart';

import 'package:jogjasplorasi/database/database_seeder.dart';
import 'package:jogjasplorasi/database/hive_boxes.dart';
import 'package:jogjasplorasi/database/quiz_local_storage.dart';
import 'package:jogjasplorasi/data/models/quiz_question_model.dart';

class QuizAnswerCheck {
  const QuizAnswerCheck({
    required this.questionId,
    required this.selectedOptionId,
    required this.correctOptionId,
    required this.isCorrect,
    required this.score,
    required this.explanation,
  });

  final String questionId;
  final String? selectedOptionId;
  final String? correctOptionId;
  final bool isCorrect;
  final int score;
  final String explanation;
}

class QuizService {
  QuizService({QuizLocalStorage? localStorage, Random? random})
      : _localStorage = localStorage ?? QuizLocalStorage(),
        _random = random ?? Random();

  final QuizLocalStorage _localStorage;
  final Random _random;

  Box<QuizQuestionModel> get _box =>
      Hive.box<QuizQuestionModel>(HiveBoxes.quizQuestions);

  Future<List<QuizQuestionModel>> getAllQuestions() async {
    final box = await _ensureSeededBox();
    return box.values.toList()..sort((a, b) => a.id.compareTo(b.id));
  }

  Future<List<QuizQuestionModel>> startQuiz({
    int limit = 10,
    String? category,
    String? difficulty,
    String? destinationSlug,
  }) async {
    final questions = await getAllQuestions();
    final normalizedCategory = _normalize(category ?? '');
    final normalizedDifficulty = _normalize(difficulty ?? '');
    final normalizedDestination = _normalize(destinationSlug ?? '');

    final filtered = questions.where((question) {
      final categoryMatches = normalizedCategory.isEmpty ||
          _normalize(question.category) == normalizedCategory;
      final difficultyMatches = normalizedDifficulty.isEmpty ||
          _normalize(question.difficulty) == normalizedDifficulty;
      final destinationMatches = normalizedDestination.isEmpty ||
          _normalize(question.destinationSlug ?? '') == normalizedDestination ||
          _normalize(question.destinationId ?? '') == normalizedDestination;

      return question.options.length >= 2 &&
          categoryMatches &&
          difficultyMatches &&
          destinationMatches;
    }).toList()
      ..shuffle(_random);

    final safeLimit = limit < 1 ? 1 : limit;
    return filtered.take(safeLimit).toList();
  }

  Future<bool> submitAnswer({
    required String questionId,
    required String selectedOptionId,
  }) async {
    final question = await getQuestionById(questionId);
    if (question == null) return false;
    return _isCorrect(question, selectedOptionId);
  }

  int calculateScore({required bool isCorrect, int timeTakenSeconds = 0}) {
    if (!isCorrect) return 0;
    final seconds = max(0, timeTakenSeconds);
    return 100 + max(0, 50 - seconds);
  }

  Future<void> saveQuizResult({
    required int score,
    required int correct,
    required int total,
  }) async {
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    await _localStorage.saveResult(
      QuizScoreModel(
        id: id,
        score: score,
        correct: correct,
        total: total,
        playedAt: DateTime.now(),
      ),
    );
  }

  Future<List<dynamic>> getQuizHistory() async {
    final results = _localStorage.getResults()
      ..sort((a, b) => b.playedAt.compareTo(a.playedAt));
    return results.cast<dynamic>();
  }

  Future<QuizQuestionModel?> getQuestionById(String id) async {
    final normalized = _normalize(id);
    if (normalized.isEmpty) return null;

    final box = await _ensureSeededBox();
    final direct = box.get(id);
    if (direct != null) return direct;

    for (final question in box.values) {
      if (_normalize(question.id) == normalized) return question;
    }
    return null;
  }

  Future<QuizAnswerCheck> checkAnswer({
    required String questionId,
    String? selectedOptionId,
    int timeTakenSeconds = 0,
  }) async {
    final question = await getQuestionById(questionId);
    final correctOptionId =
        question == null ? null : _correctOptionId(question);
    final isCorrect = question != null &&
        selectedOptionId != null &&
        _isCorrect(question, selectedOptionId);

    return QuizAnswerCheck(
      questionId: questionId,
      selectedOptionId: selectedOptionId,
      correctOptionId: correctOptionId,
      isCorrect: isCorrect,
      score: calculateScore(
        isCorrect: isCorrect,
        timeTakenSeconds: timeTakenSeconds,
      ),
      explanation: question?.explanation ?? '',
    );
  }

  Future<Box<QuizQuestionModel>> _ensureSeededBox() async {
    final box = _box;
    if (box.isEmpty) {
      developer.log(
        'Quiz question box is empty; seeding local quiz data.',
        name: 'QuizService',
      );
      await DatabaseSeeder.seedInitialData();
    }
    return box;
  }

  bool _isCorrect(QuizQuestionModel question, String selectedOptionId) {
    final correctOptionId = _correctOptionId(question);
    if (correctOptionId == null) return false;
    return selectedOptionId == correctOptionId;
  }

  String? _correctOptionId(QuizQuestionModel question) {
    if (question.correctOptionId.trim().isNotEmpty) {
      return question.correctOptionId;
    }
    if (question.correctAnswerIndex >= 0 &&
        question.correctAnswerIndex < question.options.length) {
      return question.options[question.correctAnswerIndex].id;
    }
    return question.correctOption?.id;
  }

  String _normalize(String value) {
    return value
        .toLowerCase()
        .replaceAll(RegExp(r'[_-]+'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }
}
