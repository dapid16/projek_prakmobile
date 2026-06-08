import 'package:hive/hive.dart';

class QuizOptionModel {
  const QuizOptionModel({required this.id, required this.text});

  final String id;
  final String text;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'text': text,
        'optionText': text,
      };

  factory QuizOptionModel.fromJson(Map<String, dynamic> json) {
    return QuizOptionModel(
      id: _string(json['id']),
      text: _string(json['text'], fallback: _string(json['optionText'])),
    );
  }
}

class QuizQuestionModel {
  const QuizQuestionModel({
    required this.id,
    required this.question,
    required this.options,
    required this.correctOptionId,
    required this.correctAnswerIndex,
    required this.correctAnswer,
    required this.explanation,
    required this.category,
    this.difficulty = 'normal',
    this.destinationId,
    this.destinationSlug,
    this.destinationName,
  });

  final String id;
  final String question;
  final List<QuizOptionModel> options;
  final String correctOptionId;
  final int correctAnswerIndex;
  final String correctAnswer;
  final String explanation;
  final String category;
  final String difficulty;
  final String? destinationId;
  final String? destinationSlug;
  final String? destinationName;

  bool isCorrectOption(String optionId) => optionId == correctOptionId;

  QuizOptionModel? get correctOption {
    for (final option in options) {
      if (option.id == correctOptionId) return option;
    }
    if (correctAnswerIndex >= 0 && correctAnswerIndex < options.length) {
      return options[correctAnswerIndex];
    }
    return null;
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'question': question,
        'questionText': question,
        'options': options.map((option) => option.toJson()).toList(),
        'correctOptionId': correctOptionId,
        'correctAnswerIndex': correctAnswerIndex,
        'correctAnswer': correctAnswer,
        'explanation': explanation,
        'category': category,
        'difficulty': difficulty,
        'destinationId': destinationId,
        'destinationSlug': destinationSlug,
        'destinationName': destinationName,
      };

  factory QuizQuestionModel.fromJson(Map<String, dynamic> json) {
    final rawOptions = json['options'];
    final options = <QuizOptionModel>[];
    if (rawOptions is List) {
      for (var i = 0; i < rawOptions.length; i++) {
        final item = rawOptions[i];
        if (item is Map) {
          options.add(
            QuizOptionModel.fromJson(
              item.map((key, value) => MapEntry(key.toString(), value)),
            ),
          );
        } else {
          options.add(QuizOptionModel(id: 'option_$i', text: item.toString()));
        }
      }
    }

    final correctAnswerIndex = _int(json['correctAnswerIndex'], fallback: -1);
    final correctOptionId = _string(
      json['correctOptionId'],
      fallback: correctAnswerIndex >= 0 && correctAnswerIndex < options.length
          ? options[correctAnswerIndex].id
          : '',
    );
    final correctAnswer = _string(
      json['correctAnswer'],
      fallback: correctAnswerIndex >= 0 && correctAnswerIndex < options.length
          ? options[correctAnswerIndex].text
          : '',
    );

    return QuizQuestionModel(
      id: _string(json['id']),
      question: _string(
        json['question'],
        fallback: _string(json['questionText']),
      ),
      options: options,
      correctOptionId: correctOptionId,
      correctAnswerIndex: correctAnswerIndex,
      correctAnswer: correctAnswer,
      explanation: _string(json['explanation']),
      category: _string(json['category'], fallback: 'Umum'),
      difficulty: _string(json['difficulty'], fallback: 'normal'),
      destinationId: _nullableString(json['destinationId']),
      destinationSlug: _nullableString(json['destinationSlug']),
      destinationName: _nullableString(json['destinationName']),
    );
  }
}

class QuizOptionModelAdapter extends TypeAdapter<QuizOptionModel> {
  static const _storageMarker = '__quiz_option_model_v1_map__';

  @override
  final int typeId = 3;

  @override
  QuizOptionModel read(BinaryReader reader) {
    final marker = reader.readString();
    if (marker != _storageMarker) {
      return QuizOptionModel(id: marker, text: reader.readString());
    }
    final raw = reader.readMap();
    return QuizOptionModel.fromJson(
      raw.map((key, value) => MapEntry(key.toString(), value)),
    );
  }

  @override
  void write(BinaryWriter writer, QuizOptionModel obj) {
    writer
      ..writeString(_storageMarker)
      ..writeMap(obj.toJson());
  }
}

class QuizQuestionModelAdapter extends TypeAdapter<QuizQuestionModel> {
  static const _storageMarker = '__quiz_question_model_v1_map__';

  @override
  final int typeId = 4;

  @override
  QuizQuestionModel read(BinaryReader reader) {
    final marker = reader.readString();
    if (marker != _storageMarker) {
      throw HiveError('Unsupported legacy QuizQuestionModel payload.');
    }
    final raw = reader.readMap();
    return QuizQuestionModel.fromJson(
      raw.map((key, value) => MapEntry(key.toString(), value)),
    );
  }

  @override
  void write(BinaryWriter writer, QuizQuestionModel obj) {
    writer
      ..writeString(_storageMarker)
      ..writeMap(obj.toJson());
  }
}

String _string(Object? value, {String fallback = ''}) {
  final text = value?.toString();
  if (text == null || text.isEmpty) return fallback;
  return text;
}

String? _nullableString(Object? value) {
  final text = value?.toString();
  if (text == null || text.isEmpty) return null;
  return text;
}

int _int(Object? value, {int fallback = 0}) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  return int.tryParse(value?.toString() ?? '') ?? fallback;
}
