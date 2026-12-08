import 'package:flutter/material.dart';

class ResultSection extends StatelessWidget {
  final int correct;
  final int incorrect;
  final bool isFinished;
  final bool hasWon;

  const ResultSection({
    super.key,
    required this.correct,
    required this.incorrect,
    required this.isFinished,
    required this.hasWon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text('Result', style: TextStyle(fontSize: 24)),
        const SizedBox(height: 10),
        Text('Correct : $correct', style: const TextStyle(fontSize: 20)),
        Text('Incorrect : $incorrect', style: const TextStyle(fontSize: 20)),
        const SizedBox(height: 20),
        if (isFinished)
          Text(
            hasWon ? 'You Won' : 'You Lose',
            style: const TextStyle(fontSize: 24),
          ),
      ],
    );
  }
}