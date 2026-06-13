import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/story_provider.dart';
import '../widgets/story_card.dart';
import '../widgets/loading_widget.dart';
import '../widgets/quiz_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<StoryProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E8),

      appBar: AppBar(
        backgroundColor: Colors.orange,
        centerTitle: true,
        title: const Text(
          "Peblo AI Story Buddy",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              Align(
                alignment: Alignment.center,
                child: Image.asset(
                  'assets/images/robot.jpeg',
                  height: 180,
                ),
              ),

              const SizedBox(height: 20),

              StoryCard(
                text: provider.storyText,
              ),

              const SizedBox(height: 25),

              ElevatedButton(
                onPressed: provider.playStory,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 16,
                  ),
                ),
                child: const Text(
                  "Read Me A Story",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              if (provider.isLoading)
                const LoadingWidget(),

              if (provider.errorMessage != null)
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Text(
                    provider.errorMessage!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

              const SizedBox(height: 20),

              if (provider.showQuiz)
                const QuizCard(),
            ],
          ),
        ),
      ),
    );
  }
}