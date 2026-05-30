import 'package:hive/hive.dart';

part 'itinerary.g.dart';

/// Offline itinerary – replaces Prisma Itinerary + ItineraryStop.
/// Stops are embedded directly as a List to avoid relational joins.
///
/// TypeId: 8
@HiveType(typeId: 8)
class ItineraryModel extends HiveObject {
  ItineraryModel({
    required this.id,
    required this.userId,
    required this.title,
    this.description,
    this.startDate,
    this.endDate,
    this.isActive = true,
    required this.createdAt,
    this.stops = const <ItineraryStopModel>[],
  });

  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userId;

  @HiveField(2)
  final String title;

  @HiveField(3)
  final String? description;

  @HiveField(4)
  final DateTime? startDate;

  @HiveField(5)
  final DateTime? endDate;

  @HiveField(6)
  final bool isActive;

  @HiveField(7)
  final DateTime createdAt;

  @HiveField(8)
  final List<ItineraryStopModel> stops;

  ItineraryModel copyWith({
    String? title,
    String? description,
    DateTime? startDate,
    DateTime? endDate,
    bool? isActive,
    List<ItineraryStopModel>? stops,
  }) {
    return ItineraryModel(
      id: id,
      userId: userId,
      title: title ?? this.title,
      description: description ?? this.description,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt,
      stops: stops ?? this.stops,
    );
  }
}

/// Embedded stop inside ItineraryModel.
///
/// TypeId: 9
@HiveType(typeId: 9)
class ItineraryStopModel extends HiveObject {
  ItineraryStopModel({
    required this.destinationId,
    required this.destinationName,
    this.destinationType = '',
    this.category = '',
    this.address = '',
    this.reason = '',
    this.dayIndex = 1,
    this.orderIndex = 0,
    this.note,
    this.plannedAt,
  });

  @HiveField(0)
  final String destinationId;

  @HiveField(1)
  final String destinationName;

  @HiveField(2)
  final String destinationType;

  @HiveField(3)
  final String category;

  @HiveField(4)
  final String address;

  @HiveField(5)
  final String reason;

  @HiveField(6)
  final int dayIndex;

  @HiveField(7)
  final int orderIndex;

  @HiveField(8)
  final String? note;

  @HiveField(9)
  final DateTime? plannedAt;
}

/// AI conversation stored locally.
///
/// TypeId: 10
@HiveType(typeId: 10)
class AiConversationModel extends HiveObject {
  AiConversationModel({
    required this.id,
    required this.userId,
    this.title,
    required this.createdAt,
    this.messages = const <AiMessageModel>[],
  });

  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userId;

  @HiveField(2)
  final String? title;

  @HiveField(3)
  final DateTime createdAt;

  @HiveField(4)
  final List<AiMessageModel> messages;

  AiConversationModel copyWith({
    String? title,
    List<AiMessageModel>? messages,
  }) {
    return AiConversationModel(
      id: id,
      userId: userId,
      title: title ?? this.title,
      createdAt: createdAt,
      messages: messages ?? this.messages,
    );
  }
}

/// Embedded AI message.
///
/// TypeId: 11
@HiveType(typeId: 11)
class AiMessageModel extends HiveObject {
  AiMessageModel({
    required this.id,
    required this.role,
    required this.content,
    required this.createdAt,
    this.citedDestinationIds = const <String>[],
  });

  @HiveField(0)
  final String id;

  @HiveField(1)
  final String role; // 'USER', 'ASSISTANT', 'SYSTEM'

  @HiveField(2)
  final String content;

  @HiveField(3)
  final DateTime createdAt;

  @HiveField(4)
  final List<String> citedDestinationIds;
}

/// User feedback stored locally.
///
/// TypeId: 12
@HiveType(typeId: 12)
class FeedbackModel extends HiveObject {
  FeedbackModel({
    required this.id,
    this.userId,
    this.category = 'GENERAL',
    this.rating,
    required this.message,
    required this.createdAt,
  });

  @HiveField(0)
  final String id;

  @HiveField(1)
  final String? userId;

  @HiveField(2)
  final String category;

  @HiveField(3)
  final int? rating;

  @HiveField(4)
  final String message;

  @HiveField(5)
  final DateTime createdAt;
}

/// Destination review stored locally.
///
/// TypeId: 13
@HiveType(typeId: 13)
class DestinationReviewModel extends HiveObject {
  DestinationReviewModel({
    required this.id,
    required this.userId,
    required this.destinationId,
    required this.rating,
    this.comment,
    this.visitDate,
    required this.createdAt,
  });

  @HiveField(0)
  final String id;

  @HiveField(1)
  final String userId;

  @HiveField(2)
  final String destinationId;

  @HiveField(3)
  final int rating;

  @HiveField(4)
  final String? comment;

  @HiveField(5)
  final DateTime? visitDate;

  @HiveField(6)
  final DateTime createdAt;
}
