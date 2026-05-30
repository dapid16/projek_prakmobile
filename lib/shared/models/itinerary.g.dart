// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'itinerary.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ItineraryModelAdapter extends TypeAdapter<ItineraryModel> {
  @override
  final int typeId = 8;

  @override
  ItineraryModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ItineraryModel(
      id: fields[0] as String,
      userId: fields[1] as String,
      title: fields[2] as String,
      description: fields[3] as String?,
      startDate: fields[4] as DateTime?,
      endDate: fields[5] as DateTime?,
      isActive: fields[6] as bool,
      createdAt: fields[7] as DateTime,
      stops: (fields[8] as List).cast<ItineraryStopModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, ItineraryModel obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.userId)
      ..writeByte(2)
      ..write(obj.title)
      ..writeByte(3)
      ..write(obj.description)
      ..writeByte(4)
      ..write(obj.startDate)
      ..writeByte(5)
      ..write(obj.endDate)
      ..writeByte(6)
      ..write(obj.isActive)
      ..writeByte(7)
      ..write(obj.createdAt)
      ..writeByte(8)
      ..write(obj.stops);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ItineraryModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ItineraryStopModelAdapter extends TypeAdapter<ItineraryStopModel> {
  @override
  final int typeId = 9;

  @override
  ItineraryStopModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ItineraryStopModel(
      destinationId: fields[0] as String,
      destinationName: fields[1] as String,
      destinationType: fields[2] as String,
      category: fields[3] as String,
      address: fields[4] as String,
      reason: fields[5] as String,
      dayIndex: fields[6] as int,
      orderIndex: fields[7] as int,
      note: fields[8] as String?,
      plannedAt: fields[9] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, ItineraryStopModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.destinationId)
      ..writeByte(1)
      ..write(obj.destinationName)
      ..writeByte(2)
      ..write(obj.destinationType)
      ..writeByte(3)
      ..write(obj.category)
      ..writeByte(4)
      ..write(obj.address)
      ..writeByte(5)
      ..write(obj.reason)
      ..writeByte(6)
      ..write(obj.dayIndex)
      ..writeByte(7)
      ..write(obj.orderIndex)
      ..writeByte(8)
      ..write(obj.note)
      ..writeByte(9)
      ..write(obj.plannedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ItineraryStopModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AiConversationModelAdapter extends TypeAdapter<AiConversationModel> {
  @override
  final int typeId = 10;

  @override
  AiConversationModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AiConversationModel(
      id: fields[0] as String,
      userId: fields[1] as String,
      title: fields[2] as String?,
      createdAt: fields[3] as DateTime,
      messages: (fields[4] as List).cast<AiMessageModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, AiConversationModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.userId)
      ..writeByte(2)
      ..write(obj.title)
      ..writeByte(3)
      ..write(obj.createdAt)
      ..writeByte(4)
      ..write(obj.messages);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AiConversationModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AiMessageModelAdapter extends TypeAdapter<AiMessageModel> {
  @override
  final int typeId = 11;

  @override
  AiMessageModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return AiMessageModel(
      id: fields[0] as String,
      role: fields[1] as String,
      content: fields[2] as String,
      createdAt: fields[3] as DateTime,
      citedDestinationIds: (fields[4] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, AiMessageModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.role)
      ..writeByte(2)
      ..write(obj.content)
      ..writeByte(3)
      ..write(obj.createdAt)
      ..writeByte(4)
      ..write(obj.citedDestinationIds);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AiMessageModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class FeedbackModelAdapter extends TypeAdapter<FeedbackModel> {
  @override
  final int typeId = 12;

  @override
  FeedbackModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return FeedbackModel(
      id: fields[0] as String,
      userId: fields[1] as String?,
      category: fields[2] as String,
      rating: fields[3] as int?,
      message: fields[4] as String,
      createdAt: fields[5] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, FeedbackModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.userId)
      ..writeByte(2)
      ..write(obj.category)
      ..writeByte(3)
      ..write(obj.rating)
      ..writeByte(4)
      ..write(obj.message)
      ..writeByte(5)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FeedbackModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class DestinationReviewModelAdapter
    extends TypeAdapter<DestinationReviewModel> {
  @override
  final int typeId = 13;

  @override
  DestinationReviewModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DestinationReviewModel(
      id: fields[0] as String,
      userId: fields[1] as String,
      destinationId: fields[2] as String,
      rating: fields[3] as int,
      comment: fields[4] as String?,
      visitDate: fields[5] as DateTime?,
      createdAt: fields[6] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, DestinationReviewModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.userId)
      ..writeByte(2)
      ..write(obj.destinationId)
      ..writeByte(3)
      ..write(obj.rating)
      ..writeByte(4)
      ..write(obj.comment)
      ..writeByte(5)
      ..write(obj.visitDate)
      ..writeByte(6)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DestinationReviewModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
