import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:calmira/res/repositories/ai_repository.dart';
import 'package:calmira/Models/symptom/symptom_model.dart';

class AIChatController extends GetxController {
  static AIChatController get instance => Get.find();

  final TextEditingController inputController = TextEditingController();
  final messages = <Map<String, dynamic>>[].obs;
  final isSending = false.obs;
  final aiRepo = Get.put(AIRepository());

  @override
  void onInit() {
    super.onInit();
    // Add welcome message
    messages.add({
      'role': 'ai',
      'text':
          'Hello! I\'m your AI health assistant. I can help analyze symptoms and provide general health guidance. Please describe your symptoms or ask a health question. Remember, I\'m not a doctor - always consult healthcare professionals for serious concerns.',
      'timestamp': DateTime.now(),
      'model': 'AI Health Assistant',
    });
  }

  @override
  void onClose() {
    inputController.dispose();
    super.onClose();
  }

  Future<void> sendPrompt() async {
    final text = inputController.text.trim();
    if (text.isEmpty) return;

    // Add user message
    messages.add({
      'role': 'user',
      'text': text,
      'timestamp': DateTime.now(),
    });

    inputController.clear();
    isSending.value = true;

    try {
      final res = await aiRepo.analyzeSymptoms(userMessage: text);

      if (res['success'] == true) {
        final symptomData = res['data'] as SymptomModel;

        // Add AI response with metadata
        messages.add({
          'role': 'ai',
          'text': symptomData.aiResponse,
          'timestamp': symptomData.timestamp,
          'model': symptomData.model,
          'source': symptomData.source,
        });
      } else {
        messages.add({
          'role': 'ai',
          'text':
              'Sorry, I encountered an error while analyzing your symptoms. Please try again or contact support if the problem persists.',
          'timestamp': DateTime.now(),
          'model': 'Error Handler',
        });
      }
    } catch (e) {
      messages.add({
        'role': 'ai',
        'text': 'Sorry, something went wrong. Please try again.',
        'timestamp': DateTime.now(),
        'model': 'Error Handler',
      });
    } finally {
      isSending.value = false;
    }
  }

  void clearChat() {
    messages.clear();
    // Re-add welcome message
    messages.add({
      'role': 'ai',
      'text':
          'Hello! I\'m your AI health assistant. I can help analyze symptoms and provide general health guidance. Please describe your symptoms or ask a health question. Remember, I\'m not a doctor - always consult healthcare professionals for serious concerns.',
      'timestamp': DateTime.now(),
      'model': 'AI Health Assistant',
    });
  }
}
