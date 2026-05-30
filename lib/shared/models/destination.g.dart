// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'destination.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DestinationModelAdapter extends TypeAdapter<DestinationModel> {
  @override
  final int typeId = 1;

  @override
  DestinationModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DestinationModel(
      id: fields[0] as String,
      name: fields[2] as String,
      category: fields[4] as String,
      description: fields[5] as String,
      latitude: fields[9] as double,
      longitude: fields[10] as double,
      imageUrl: fields[11] as String,
      rating: fields[12] as double,
      ticketPrice: fields[13] as String,
      openHours: fields[14] as String,
      slug: fields[1] as String,
      type: fields[3] as String,
      story: fields[6] as String,
      localInsight: fields[7] as String,
      address: fields[8] as String,
      bestTimeToVisit: fields[15] as String,
      recommendedDuration: fields[16] as String,
      culturalValue: fields[17] as int,
      isFeatured: fields[18] as bool,
      isVerified: fields[19] as bool,
      isActive: fields[20] as bool,
      tags: (fields[21] as List).cast<String>(),
      isFavorite: fields[22] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, DestinationModel obj) {
    writer
      ..writeByte(23)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.slug)
      ..writeByte(2)
      ..write(obj.name)
      ..writeByte(3)
      ..write(obj.type)
      ..writeByte(4)
      ..write(obj.category)
      ..writeByte(5)
      ..write(obj.description)
      ..writeByte(6)
      ..write(obj.story)
      ..writeByte(7)
      ..write(obj.localInsight)
      ..writeByte(8)
      ..write(obj.address)
      ..writeByte(9)
      ..write(obj.latitude)
      ..writeByte(10)
      ..write(obj.longitude)
      ..writeByte(11)
      ..write(obj.imageUrl)
      ..writeByte(12)
      ..write(obj.rating)
      ..writeByte(13)
      ..write(obj.ticketPrice)
      ..writeByte(14)
      ..write(obj.openHours)
      ..writeByte(15)
      ..write(obj.bestTimeToVisit)
      ..writeByte(16)
      ..write(obj.recommendedDuration)
      ..writeByte(17)
      ..write(obj.culturalValue)
      ..writeByte(18)
      ..write(obj.isFeatured)
      ..writeByte(19)
      ..write(obj.isVerified)
      ..writeByte(20)
      ..write(obj.isActive)
      ..writeByte(21)
      ..write(obj.tags)
      ..writeByte(22)
      ..write(obj.isFavorite);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DestinationModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
