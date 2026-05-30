import 'dart:math' as math;

/// Ported from `backend/src/utils/scoring.js`.
///
/// Provides time-based score calculation for quiz answers.
class QuizScoringUtil {
  const QuizScoringUtil();

  /// Calculates the score for a single quiz answer.
  ///
  /// If [isCorrect] is false, returns 0.
  /// Otherwise: 100 + max(0, 50 − floor(timeTakenSeconds)).
  ///
  /// This means a correct answer is worth at least 100 points,
  /// with up to 50 bonus points for answering quickly (under 50 seconds).
  int scoreAnswer({
    required bool isCorrect,
    required int timeTakenSeconds,
  }) {
    if (!isCorrect) return 0;
    final t = math.max(0, timeTakenSeconds);
    return 100 + math.max(0, 50 - t);
  }
}
