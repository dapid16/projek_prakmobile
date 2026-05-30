import 'package:hive/hive.dart';

part 'quiz_models.g.dart';

/// Embeds options directly inside the question – eliminates the
/// separate QuizOption table from the Prisma schema.
///
/// TypeId: 4
@HiveType(typeId: 4)
class QuizQuestionModel extends HiveObject {
  QuizQuestionModel({
    required this.id,
    required this.questionText,
    required this.category,
    this.difficulty = 'normal',
    this.explanation,
    this.isActive = true,
    required this.options,
  });

  @HiveField(0)
  final String id;

  @HiveField(1)
  final String questionText;

  @HiveField(2)
  final String category;

  @HiveField(3)
  final String difficulty;

  @HiveField(4)
  final String? explanation;

  @HiveField(5)
  final bool isActive;

  @HiveField(6)
  final List<QuizOptionModel> options;
}

/// Embedded option inside QuizQuestionModel.
///
/// TypeId: 5
@HiveType(typeId: 5)
class QuizOptionModel extends HiveObject {
  QuizOptionModel({
    required this.id,
    required this.optionText,
    this.isCorrect = false,
  });

  @HiveField(0)
  final String id;

  @HiveField(1)
  final String optionText;

  @HiveField(2)
  final bool isCorrect;
}

/// Tracks a single quiz attempt (maps to Prisma QuizAttempt + answers).
///
/// TypeId: 6
@HiveType(typeId: 6)
class QuizAttemptModel extends HiveObject {
  QuizAttemptModel({
    required this.id,
    required this.userId,
    required this.startedAt,
    this.finishedAt,
    this.totalQuestions = 5,
    this.correctAnswers = 0,
    this.totalScore = 0,
    this.answers = const <QuizAttemptAnswerModel>[],
  });

  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userId;

  @HiveField(2)
  final DateTime startedAt;

  @HiveField(3)
  final DateTime? finishedAt;

  @HiveField(4)
  final int totalQuestions;

  @HiveField(5)
  final int correctAnswers;

  @HiveField(6)
  final int totalScore;

  @HiveField(7)
  final List<QuizAttemptAnswerModel> answers;

  QuizAttemptModel copyWith({
    DateTime? finishedAt,
    int? correctAnswers,
    int? totalScore,
    List<QuizAttemptAnswerModel>? answers,
  }) {
    return QuizAttemptModel(
      id: id,
      userId: userId,
      startedAt: startedAt,
      finishedAt: finishedAt ?? this.finishedAt,
      totalQuestions: totalQuestions,
      correctAnswers: correctAnswers ?? this.correctAnswers,
      totalScore: totalScore ?? this.totalScore,
      answers: answers ?? this.answers,
    );
  }
}

/// Embedded answer inside QuizAttemptModel.
///
/// TypeId: 7
@HiveType(typeId: 7)
class QuizAttemptAnswerModel extends HiveObject {
  QuizAttemptAnswerModel({
    required this.questionId,
    this.selectedOptionId,
    this.isCorrect = false,
    this.timeTakenSeconds = 0,
    this.score = 0,
  });

  @HiveField(0)
  final String questionId;

  @HiveField(1)
  final String? selectedOptionId;

  @HiveField(2)
  final bool isCorrect;

  @HiveField(3)
  final int timeTakenSeconds;

  @HiveField(4)
  final int score;
}

/// Kept for backward compatibility with the existing quiz score history box.
/// TypeId: 2 (same as original QuizScoreAdapter).
@HiveType(typeId: 2)
class QuizScoreModel extends HiveObject {
  QuizScoreModel({
    required this.id,
    required this.score,
    required this.correct,
    required this.total,
    required this.playedAt,
  });

  @HiveField(0)
  final String id;

  @HiveField(1)
  final int score;

  @HiveField(2)
  final int correct;

  @HiveField(3)
  final int total;

  @HiveField(4)
  final DateTime playedAt;
}
