import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:jogjasplorasi/core/constants/app_constants.dart';
import 'package:jogjasplorasi/data/models/quiz_question_model.dart';
import 'package:jogjasplorasi/data/services/quiz_service.dart';
import 'package:jogjasplorasi/database/quiz_local_storage.dart';

enum QuizPhase { lobby, question, result }

class QuizController extends GetxController {
  QuizController(this._quizService);

  static const int questionSeconds = 15;

  final QuizService _quizService;

  final RxBool isLoading = false.obs;
  final RxBool isSubmitting = false.obs;
  final RxBool isFinished = false.obs;
  final RxString errorMessage = ''.obs;
  final Rx<QuizPhase> phase = QuizPhase.lobby.obs;
  final RxList<QuizQuestionModel> questions = <QuizQuestionModel>[].obs;
  final RxInt currentIndex = 0.obs;
  final RxInt score = 0.obs;
  final RxInt correctCount = 0.obs;
  final RxInt wrongCount = 0.obs;
  final RxInt remainingTime = questionSeconds.obs;
  final RxMap<String, String> selectedAnswers = <String, String>{}.obs;
  final RxMap<String, int> answerTimes = <String, int>{}.obs;
  final RxList<QuizScoreModel> quizHistory = <QuizScoreModel>[].obs;

  Timer? _timer;
  ValueListenable<Box<QuizScoreModel>>? _historyListenable;
  VoidCallback? _historyListener;

  QuizQuestionModel? get currentQuestion {
    final index = currentIndex.value;
    if (index < 0 || index >= questions.length) return null;
    return questions[index];
  }

  @override
  void onInit() {
    super.onInit();
    _watchQuizHistory();
    loadHistory();
  }

  @override
  void onClose() {
    _timer?.cancel();
    final listener = _historyListener;
    if (listener != null) {
      _historyListenable?.removeListener(listener);
    }
    super.onClose();
  }

  Future<void> startQuiz({
    int totalQuestions = 5,
    String? category,
    String? difficulty,
    String? destinationSlug,
  }) async {
    _timer?.cancel();
    _resetAttemptState();
    isLoading.value = true;
    isSubmitting.value = true;
    clearError();

    try {
      final loadedQuestions = await loadQuestions(
        totalQuestions: totalQuestions,
        category: category,
        difficulty: difficulty,
        destinationSlug: destinationSlug,
      );

      if (loadedQuestions.isEmpty) {
        _resetAttemptState();
        errorMessage.value =
            'Soal kuis belum tersedia. Coba jalankan ulang data kuis terlebih dahulu.';
        return;
      }

      questions.assignAll(loadedQuestions);
      phase.value = QuizPhase.question;
      remainingTime.value = questionSeconds;
      isFinished.value = false;
      _startTimer();
    } catch (_) {
      _resetAttemptState();
      errorMessage.value =
          'Kuis belum bisa dimulai. Coba cek koneksi dan masuk ulang.';
    } finally {
      isLoading.value = false;
      isSubmitting.value = false;
    }
  }

  Future<List<QuizQuestionModel>> loadQuestions({
    int totalQuestions = 5,
    String? category,
    String? difficulty,
    String? destinationSlug,
  }) async {
    final models = await _quizService.startQuiz(
      limit: totalQuestions,
      category: category,
      difficulty: difficulty,
      destinationSlug: destinationSlug,
    );

    return models.map(_toDisplayQuestion).toList();
  }

  Future<void> selectAnswer(int optionIndex) {
    return submitAnswer(optionIndex);
  }

  Future<void> submitAnswer(int optionIndex) async {
    final current = currentQuestion;
    if (current == null || isSubmitting.value) return;
    if (optionIndex < 0 || optionIndex >= current.options.length) return;

    final option = current.options[optionIndex];
    selectedAnswers[current.id] = option.id;
    answerTimes[current.id] = questionSeconds - remainingTime.value;

    await nextQuestion();
  }

  Future<void> nextQuestion() async {
    if (isSubmitting.value) return;

    if (currentIndex.value >= questions.length - 1) {
      await finishQuiz();
      return;
    }

    currentIndex.value += 1;
    remainingTime.value = questionSeconds;
  }

  Future<void> finishQuiz() async {
    if (isSubmitting.value || questions.isEmpty) return;

    _timer?.cancel();
    isSubmitting.value = true;
    remainingTime.value = 0;
    clearError();

    try {
      var nextScore = 0;
      var nextCorrect = 0;

      for (final question in questions) {
        final check = await _quizService.checkAnswer(
          questionId: question.id,
          selectedOptionId: selectedAnswers[question.id],
          timeTakenSeconds: answerTimes[question.id] ?? questionSeconds,
        );

        if (check.isCorrect) nextCorrect += 1;
        nextScore += check.score;
      }

      final total = questions.length;
      await saveScore(score: nextScore, correct: nextCorrect, total: total);

      score.value = nextScore;
      correctCount.value = nextCorrect;
      wrongCount.value = total - nextCorrect;
      isFinished.value = true;
      phase.value = QuizPhase.result;
      await loadHistory();
    } catch (_) {
      phase.value = QuizPhase.lobby;
      isFinished.value = false;
      errorMessage.value =
          'Jawaban belum bisa dikirim. Coba ulangi saat koneksi stabil.';
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<void> saveScore({
    required int score,
    required int correct,
    required int total,
  }) {
    return _quizService.saveQuizResult(
      score: score,
      correct: correct,
      total: total,
    );
  }

  Future<void> loadHistory() async {
    try {
      final history = await _quizService.getQuizHistory();
      quizHistory.assignAll(history.whereType<QuizScoreModel>());
    } catch (_) {
      errorMessage.value =
          'Riwayat skor lokal belum bisa dimuat dari perangkat ini.';
    }
  }

  void restartQuiz() {
    _timer?.cancel();
    _resetAttemptState();
  }

  void clearError() {
    errorMessage.value = '';
  }

  void _startTimer() {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (phase.value != QuizPhase.question || isSubmitting.value) return;

      if (remainingTime.value <= 1) {
        unawaited(nextQuestion());
      } else {
        remainingTime.value -= 1;
      }
    });
  }

  void _resetAttemptState() {
    phase.value = QuizPhase.lobby;
    questions.clear();
    currentIndex.value = 0;
    score.value = 0;
    correctCount.value = 0;
    wrongCount.value = 0;
    remainingTime.value = questionSeconds;
    selectedAnswers.clear();
    answerTimes.clear();
    isFinished.value = false;
    isSubmitting.value = false;
    isLoading.value = false;
    errorMessage.value = '';
  }

  void _watchQuizHistory() {
    _historyListenable =
        Hive.box<QuizScoreModel>(AppConstants.quizScoresBox).listenable();
    _historyListener = () {
      unawaited(loadHistory());
    };
    _historyListenable?.addListener(_historyListener!);
  }

  QuizQuestionModel _toDisplayQuestion(QuizQuestionModel model) {
    final correctOptionId = model.correctOptionId.trim().isNotEmpty
        ? model.correctOptionId
        : model.correctOption?.id ?? '';
    final options = model.options
        .map(
          (option) => QuizOptionModel(
            id: option.id,
            text: _readableOptionText(option.text),
          ),
        )
        .toList()
      ..shuffle();
    final correctAnswerIndex =
        options.indexWhere((option) => option.id == correctOptionId);

    return QuizQuestionModel(
      id: model.id,
      question: model.question,
      options: options,
      correctOptionId: correctOptionId,
      correctAnswerIndex: correctAnswerIndex >= 0
          ? correctAnswerIndex
          : model.correctAnswerIndex,
      correctAnswer: _readableOptionText(model.correctAnswer),
      explanation: model.explanation,
      category: model.category,
      difficulty: model.difficulty,
      destinationId: model.destinationId,
      destinationSlug: model.destinationSlug,
      destinationName: model.destinationName,
    );
  }

  String _readableOptionText(String value) {
    final text = value.trim();
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }
}
