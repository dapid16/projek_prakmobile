// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserModelAdapter extends TypeAdapter<UserModel> {
  @override
  final int typeId = 0;

  @override
  UserModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserModel(
      id: fields[0] as String,
      name: fields[1] as String,
      email: fields[2] as String,
      joinedAt: fields[3] as DateTime,
      passwordHash: fields[4] as String,
      role: fields[5] as String,
      isActive: fields[6] as bool,
      username: fields[7] as String?,
      bio: fields[8] as String?,
      avatarUrl: fields[9] as String?,
      phone: fields[10] as String?,
      birthdate: fields[11] as DateTime?,
      quizBestScore: fields[12] as int,
      visitedCount: fields[13] as int,
      preferences: fields[14] as UserPreferenceModel?,
      favoriteDestinationIds: (fields[15] as List).cast<String>(),
      visitedDestinationIds: (fields[16] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, UserModel obj) {
    writer
      ..writeByte(17)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.email)
      ..writeByte(3)
      ..write(obj.joinedAt)
      ..writeByte(4)
      ..write(obj.passwordHash)
      ..writeByte(5)
      ..write(obj.role)
      ..writeByte(6)
      ..write(obj.isActive)
      ..writeByte(7)
      ..write(obj.username)
      ..writeByte(8)
      ..write(obj.bio)
      ..writeByte(9)
      ..write(obj.avatarUrl)
      ..writeByte(10)
      ..write(obj.phone)
      ..writeByte(11)
      ..write(obj.birthdate)
      ..writeByte(12)
      ..write(obj.quizBestScore)
      ..writeByte(13)
      ..write(obj.visitedCount)
      ..writeByte(14)
      ..write(obj.preferences)
      ..writeByte(15)
      ..write(obj.favoriteDestinationIds)
      ..writeByte(16)
      ..write(obj.visitedDestinationIds);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class UserPreferenceModelAdapter extends TypeAdapter<UserPreferenceModel> {
  @override
  final int typeId = 3;

  @override
  UserPreferenceModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserPreferenceModel(
      themeMode: fields[0] as String,
      accentColor: fields[1] as String,
      language: fields[2] as String,
      notificationEnabled: fields[3] as bool,
      recommendationRadiusKm: fields[4] as int,
      preferredCategories: (fields[5] as List).cast<String>(),
      preferredMoods: (fields[6] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, UserPreferenceModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.themeMode)
      ..writeByte(1)
      ..write(obj.accentColor)
      ..writeByte(2)
      ..write(obj.language)
      ..writeByte(3)
      ..write(obj.notificationEnabled)
      ..writeByte(4)
      ..write(obj.recommendationRadiusKm)
      ..writeByte(5)
      ..write(obj.preferredCategories)
      ..writeByte(6)
      ..write(obj.preferredMoods);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserPreferenceModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
