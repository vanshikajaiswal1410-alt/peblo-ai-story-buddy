import 'package:flutter/material.dart';

class StoryCard extends StatelessWidget {
  final String text;

  const StoryCard({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),

      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 18,
            height: 1.5,
          ),
        ),
      ),
    );
  }
}