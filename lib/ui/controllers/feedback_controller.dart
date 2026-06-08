import 'package:get/get.dart';

import 'package:jogjasplorasi/data/models/feedback_model.dart';
import 'package:jogjasplorasi/data/services/feedback_service.dart';

class FeedbackController extends GetxController {
  FeedbackController(this._feedbackService);

  final FeedbackService _feedbackService;

  final isSubmitting = false.obs;
  final isLoadingHistory = false.obs;
  final errorMessage = ''.obs;
  final successMessage = ''.obs;
  final selectedRating = 5.obs;
  final selectedCategory = 'GENERAL'.obs;
  final feedbackHistory = <FeedbackModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadFeedbackHistory();
  }

  void setRating(int value) {
    selectedRating.value = value.clamp(1, 5);
  }

  void setCategory(String value) {
    selectedCategory.value = value.trim().isEmpty ? 'GENERAL' : value.trim();
  }

  Future<bool> submitFeedback({
    required String suggestion,
    required String impression,
  }) async {
    clearMessages();

    final cleanSuggestion = suggestion.trim();
    final cleanImpression = impression.trim();

    if (cleanSuggestion.length < 5 || cleanImpression.length < 5) {
      errorMessage.value = 'Isi saran dan kesan minimal 5 karakter.';
      return false;
    }

    isSubmitting.value = true;
    try {
      await _feedbackService.submitFeedback(
        rating: selectedRating.value,
        suggestion: cleanSuggestion,
        impression: cleanImpression,
        category: selectedCategory.value,
      );
      await loadFeedbackHistory();
      successMessage.value =
          'Saran dan kesan berhasil disimpan di perangkat ini.';
      return true;
    } catch (_) {
      errorMessage.value =
          'Feedback belum bisa disimpan. Coba ulangi beberapa saat lagi.';
      return false;
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<void> loadFeedbackHistory() async {
    if (isLoadingHistory.value) return;

    isLoadingHistory.value = true;
    try {
      final entries = await _feedbackService.getFeedbackHistory();
      feedbackHistory.assignAll(entries.take(8));
    } catch (_) {
      errorMessage.value =
          'Riwayat feedback lokal belum bisa dimuat dari perangkat ini.';
    } finally {
      isLoadingHistory.value = false;
    }
  }

  void clearMessages() {
    errorMessage.value = '';
    successMessage.value = '';
  }
}
