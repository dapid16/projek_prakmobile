import 'package:hive/hive.dart';

import 'package:jogjasplorasi/database/hive_boxes.dart';

class QuizScoreModel {
  QuizScoreModel({
    required this.id,
    required this.score,
    required this.correct,
    required this.total,
    required this.playedAt,
  });

  final String id;
  final int score;
  final int correct;
  final int total;
  final DateTime playedAt;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'score': score,
        'correct': correct,
        'total': total,
        'playedAt': playedAt.toIso8601String(),
      };

  factory QuizScoreModel.fromJson(Map<String, dynamic> json) {
    return QuizScoreModel(
      id: json['id']?.toString() ?? '',
      score: _toInt(json['score']),
      correct: _toInt(json['correct']),
      total: _toInt(json['total']),
      playedAt: DateTime.tryParse(json['playedAt']?.toString() ?? '') ??
          DateTime.now(),
    );
  }

  static int _toInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}

class QuizScoreAdapter extends TypeAdapter<QuizScoreModel> {
  static const _storageMarker = '__quiz_score_model_v2_map__';

  @override
  final int typeId = 2;

  @override
  QuizScoreModel read(BinaryReader reader) {
    final first = reader.readString();
    if (first == _storageMarker) {
      final raw = reader.readMap();
      return QuizScoreModel.fromJson(
        raw.map((key, value) => MapEntry(key.toString(), value)),
      );
    }

    return QuizScoreModel(
      id: first,
      score: reader.readInt(),
      correct: reader.readInt(),
      total: reader.readInt(),
      playedAt: DateTime.parse(reader.readString()),
    );
  }

  @override
  void write(BinaryWriter writer, QuizScoreModel obj) {
    writer
      ..writeString(_storageMarker)
      ..writeMap(obj.toJson());
  }
}

class QuizLocalStorage {
  Box<QuizScoreModel> get _results =>
      Hive.box<QuizScoreModel>(HiveBoxes.quizResults);

  List<QuizScoreModel> getResults() {
    return _results.values.toList();
  }

  Future<void> saveResult(QuizScoreModel result) {
    return _results.put(result.id, result);
  }

  Future<void> clearResults() {
    return _results.clear();
  }
}
