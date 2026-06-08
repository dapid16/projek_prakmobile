import 'dart:async';

import 'package:get/get.dart';

import 'package:jogjasplorasi/core/constants/ai_constants.dart';
import 'package:jogjasplorasi/data/services/ai_guide_service.dart';

class GuideChatMessage {
  const GuideChatMessage({
    required this.text,
    required this.isUser,
  });

  final String text;
  final bool isUser;

  Map<String, String> toOpenAiMessage() {
    return <String, String>{
      'role': isUser ? 'user' : 'assistant',
      'content': text,
    };
  }
}

class GuideController extends GetxController {
  GuideController(this._aiGuideService);

  final AiGuideService _aiGuideService;

  final RxBool isLoading = false.obs;
  final RxBool isTyping = false.obs;
  final RxBool isStreaming = false.obs;
  final RxString errorMessage = ''.obs;
  final RxString inputText = ''.obs;
  final RxList<GuideChatMessage> chatMessages = <GuideChatMessage>[].obs;
  final RxList<String> suggestedPrompts = <String>[].obs;
  final RxBool hasApiKey = AiConstants.apiKey.trim().isNotEmpty.obs;

  bool _closed = false;
  String? _lastUserMessage;

  @override
  void onInit() {
    super.onInit();
    loadSuggestedPrompts();
  }

  @override
  void onClose() {
    _closed = true;
    super.onClose();
  }

  Future<void> sendMessage(String message) async {
    final trimmed = message.trim();
    if (trimmed.isEmpty || isTyping.value) return;

    clearError();
    inputText.value = '';
    isLoading.value = true;
    isTyping.value = true;
    _lastUserMessage = trimmed;

    final historyBeforeUserMessage = chatMessages
        .where((message) => message.text.trim().isNotEmpty)
        .take(10)
        .map((message) => message.toOpenAiMessage())
        .toList(growable: false);

    addUserMessage(trimmed);
    addAssistantMessage('');

    try {
      final answer = await _aiGuideService.sendMessage(
        trimmed,
        history: historyBeforeUserMessage,
      );

      if (_closed) return;
      isLoading.value = false;
      isStreaming.value = true;

      await for (final response in _typewriter(answer.trim())) {
        if (_closed) return;
        updateAssistantTypingText(response);
      }

      if (_closed) return;

      final last = chatMessages.isEmpty ? null : chatMessages.last;
      if (last != null && !last.isUser && last.text.trim().isEmpty) {
        updateAssistantTypingText(
          'Kanca Jogja belum mengembalikan jawaban. Coba kirim ulang.',
        );
      }
    } catch (_) {
      if (_closed) return;

      const fallback =
          'Kanca Jogja sedang tidak bisa dihubungi. Coba cek koneksi, API key, atau jalankan lewat Android jika web terkena CORS.';
      errorMessage.value = fallback;
      updateAssistantTypingText(fallback);
    } finally {
      if (!_closed) {
        isLoading.value = false;
        isTyping.value = false;
        isStreaming.value = false;
      }
    }
  }

  Future<void> retryLastMessage() async {
    final message = _lastUserMessage;
    if (message == null || message.trim().isEmpty) return;
    await sendMessage(message);
  }

  void clearChat() {
    chatMessages.clear();
    clearError();
    _lastUserMessage = null;
    _aiGuideService.resetConversation();
  }

  void addUserMessage(String message) {
    final trimmed = message.trim();
    if (trimmed.isEmpty) return;
    chatMessages.add(GuideChatMessage(text: trimmed, isUser: true));
  }

  void addAssistantMessage(String message) {
    chatMessages.add(GuideChatMessage(text: message, isUser: false));
  }

  void updateAssistantTypingText(String message) {
    if (chatMessages.isEmpty || chatMessages.last.isUser) {
      addAssistantMessage(message);
      return;
    }

    final updated = chatMessages.toList(growable: true);
    updated[updated.length - 1] =
        GuideChatMessage(text: message, isUser: false);
    chatMessages.assignAll(updated);
  }

  void loadSuggestedPrompts() {
    suggestedPrompts.assignAll(const <String>[
      'Rekomendasi hari ini',
      'Budaya dekat saya',
      'Hidden gems kuliner',
    ]);
  }

  void setInputText(String value) {
    inputText.value = value;
  }

  void clearError() {
    errorMessage.value = '';
  }

  Stream<String> _typewriter(String text) async* {
    final tokens = text.split(' ');
    var buffer = '';

    for (final token in tokens) {
      await Future<void>.delayed(const Duration(milliseconds: 22));
      buffer = '$buffer $token'.trim();
      yield buffer;
    }
  }
}
