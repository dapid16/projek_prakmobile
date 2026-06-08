import 'package:hive/hive.dart';

import 'package:jogjasplorasi/data/models/destination_model.dart';
import 'package:jogjasplorasi/data/models/quiz_question_model.dart';
import 'package:jogjasplorasi/data/seed/destination_seed.dart';
import 'package:jogjasplorasi/data/seed/quiz_seed.dart';
import 'package:jogjasplorasi/database/hive_boxes.dart';

abstract final class DatabaseSeeder {
  static Future<void> seedInitialData() async {
    await _seedDestinations();
    await _seedQuizQuestions();
  }

  static Future<void> _seedDestinations() async {
    final box = Hive.box<DestinationModel>(HiveBoxes.destinations);
    if (box.isNotEmpty) return;

    final entries = <String, DestinationModel>{
      for (final destination in destinationSeed)
        _destinationKey(destination): destination,
    };

    await box.putAll(entries);
  }

  static Future<void> _seedQuizQuestions() async {
    final box = Hive.box<QuizQuestionModel>(HiveBoxes.quizQuestions);
    if (box.isNotEmpty) return;

    final entries = <String, QuizQuestionModel>{
      for (final question in quizSeed) question.id: question,
    };

    await box.putAll(entries);
  }

  static String _destinationKey(DestinationModel destination) {
    if (destination.slug.trim().isNotEmpty) return destination.slug;
    return destination.id;
  }
}
