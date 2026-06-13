import 'package:flutter/material.dart';
import '../services/tts_service.dart';

class StoryProvider extends ChangeNotifier {
  final TTSService ttsService = TTSService();

  bool isLoading = false;
  bool showQuiz = false;

  String? errorMessage;

  final String storyText =
      "Once upon a time, a clever little robot named Pip lost his shiny blue gear in the Whispering Woods...";

  Future<void> playStory() async {
    try {
      isLoading = true;
      showQuiz = false;
      errorMessage = null;

      notifyListeners();

      ttsService.setCompletionHandler(() {
        showQuiz = true;
        notifyListeners();
      });

      await ttsService.speak(storyText);

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;

      errorMessage =
          "Oops! Unable to play the story. Please try again.";

      notifyListeners();
    }
  }
}