// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_models.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class QuizQuestionModelAdapter extends TypeAdapter<QuizQuestionModel> {
  @override
  final int typeId = 4;

  @override
  QuizQuestionModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return QuizQuestionModel(
      id: fields[0] as String,
      questionText: fields[1] as String,
      category: fields[2] as String,
      difficulty: fields[3] as String,
      explanation: fields[4] as String?,
      isActive: fields[5] as bool,
      options: (fields[6] as List).cast<QuizOptionModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, QuizQuestionModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.questionText)
      ..writeByte(2)
      ..write(obj.category)
      ..writeByte(3)
      ..write(obj.difficulty)
      ..writeByte(4)
      ..write(obj.explanation)
      ..writeByte(5)
      ..write(obj.isActive)
      ..writeByte(6)
      ..write(obj.options);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuizQuestionModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class QuizOptionModelAdapter extends TypeAdapter<QuizOptionModel> {
  @override
  final int typeId = 5;

  @override
  QuizOptionModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return QuizOptionModel(
      id: fields[0] as String,
      optionText: fields[1] as String,
      isCorrect: fields[2] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, QuizOptionModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.optionText)
      ..writeByte(2)
      ..write(obj.isCorrect);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuizOptionModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class QuizAttemptModelAdapter extends TypeAdapter<QuizAttemptModel> {
  @override
  final int typeId = 6;

  @override
  QuizAttemptModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return QuizAttemptModel(
      id: fields[0] as String,
      userId: fields[1] as String,
      startedAt: fields[2] as DateTime,
      finishedAt: fields[3] as DateTime?,
      totalQuestions: fields[4] as int,
      correctAnswers: fields[5] as int,
      totalScore: fields[6] as int,
      answers: (fields[7] as List).cast<QuizAttemptAnswerModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, QuizAttemptModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.userId)
      ..writeByte(2)
      ..write(obj.startedAt)
      ..writeByte(3)
      ..write(obj.finishedAt)
      ..writeByte(4)
      ..write(obj.totalQuestions)
      ..writeByte(5)
      ..write(obj.correctAnswers)
      ..writeByte(6)
      ..write(obj.totalScore)
      ..writeByte(7)
      ..write(obj.answers);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuizAttemptModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class QuizAttemptAnswerModelAdapter
    extends TypeAdapter<QuizAttemptAnswerModel> {
  @override
  final int typeId = 7;

  @override
  QuizAttemptAnswerModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return QuizAttemptAnswerModel(
      questionId: fields[0] as String,
      selectedOptionId: fields[1] as String?,
      isCorrect: fields[2] as bool,
      timeTakenSeconds: fields[3] as int,
      score: fields[4] as int,
    );
  }

  @override
  void write(BinaryWriter writer, QuizAttemptAnswerModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.questionId)
      ..writeByte(1)
      ..write(obj.selectedOptionId)
      ..writeByte(2)
      ..write(obj.isCorrect)
      ..writeByte(3)
      ..write(obj.timeTakenSeconds)
      ..writeByte(4)
      ..write(obj.score);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuizAttemptAnswerModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class QuizScoreModelAdapter extends TypeAdapter<QuizScoreModel> {
  @override
  final int typeId = 2;

  @override
  QuizScoreModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return QuizScoreModel(
      id: fields[0] as String,
      score: fields[1] as int,
      correct: fields[2] as int,
      total: fields[3] as int,
      playedAt: fields[4] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, QuizScoreModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.score)
      ..writeByte(2)
      ..write(obj.correct)
      ..writeByte(3)
      ..write(obj.total)
      ..writeByte(4)
      ..write(obj.playedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuizScoreModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
