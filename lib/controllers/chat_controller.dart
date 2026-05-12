import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/chat_message.dart';
import '../services/api_service.dart';

class ChatController extends GetxController {
  final ApiService _apiService = ApiService();
  
  // Observable list of messages
  final RxList<ChatMessage> messages = <ChatMessage>[].obs;
  
  // Observable for loading state
  final RxBool isLoading = false.obs;
  
  // Text controller for the input field
  final TextEditingController textController = TextEditingController();
  
  // Scroll controller to keep list at bottom
  final ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    // Add a welcome message
    messages.add(ChatMessage(
      text: "أهلاً بك! أنا مساعدك الذكي، كيف يمكنني مساعدتك اليوم؟",
      isUser: false,
      timestamp: DateTime.now(),
    ));
  }

  void sendMessage() async {
    final String text = textController.text.trim();
    if (text.isEmpty) return;

    // Clear input
    textController.clear();

    // Add user message to list
    messages.add(ChatMessage(
      text: text,
      isUser: true,
      timestamp: DateTime.now(),
    ));

    // Scroll to bottom
    _scrollToBottom();

    // Start loading
    isLoading.value = true;

    try {
      // Get AI response
      final String response = await _apiService.getChatResponse(text);

      // Add AI response to list
      messages.add(ChatMessage(
        text: response,
        isUser: false,
        timestamp: DateTime.now(),
      ));
    } finally {
      // Stop loading
      isLoading.value = false;
      _scrollToBottom();
    }
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void onClose() {
    textController.dispose();
    scrollController.dispose();
    super.onClose();
  }
}
