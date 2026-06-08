import 'package:hive/hive.dart';

import 'package:jogjasplorasi/data/models/feedback_model.dart';
import 'package:jogjasplorasi/database/hive_boxes.dart';

class FeedbackLocalStorage {
  Box<dynamic> get _feedback => Hive.box<dynamic>(HiveBoxes.feedback);

  List<FeedbackModel> getEntries() {
    return _feedback.values.map(_readEntry).whereType<FeedbackModel>().toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<void> saveEntry(FeedbackModel entry) {
    return _feedback.put(entry.id, entry.toJson());
  }

  Future<void> deleteEntry(String id) {
    return _feedback.delete(id);
  }

  Future<void> clear() {
    return _feedback.clear();
  }

  FeedbackModel? _readEntry(Object? value) {
    if (value is FeedbackModel) return value;
    if (value is Map) {
      return FeedbackModel.fromJson(
        value.map((key, value) => MapEntry(key.toString(), value)),
      );
    }
    return null;
  }
}
