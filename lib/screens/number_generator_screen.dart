import 'dart:math';
import 'package:flutter/material.dart';
import 'package:number_generator/widgets/button_generator.dart';
import '../widgets/number_box.dart';
import '../widgets/result_section.dart';

class NumberGeneratorScreen extends StatefulWidget {
  const NumberGeneratorScreen({super.key});

  @override
  State<NumberGeneratorScreen> createState() => _NumberGeneratorScreenState();
}

class _NumberGeneratorScreenState extends State<NumberGeneratorScreen> {
  static const int _maxRounds = 10;

  final Random _random = Random();

  int _roundsPlayed = 0;
  int? _leftNumber;
  int? _rightNumber;
  int _correct = 0;
  int _incorrect = 0;

  bool get _hasStarted => _leftNumber != null;
  bool get _isFinished => _roundsPlayed >= _maxRounds;
  bool get _hasWon => _correct > _incorrect;
  bool get _canTapBoxes => _hasStarted && !_isFinished;

  int _randomNumber() => _random.nextInt(100) + 1; 


  void _generatePair() {
    final left = _randomNumber();
    int right;
    do {
      right = _randomNumber();
    } while (right == left);

    _leftNumber = left;
    _rightNumber = right;
  }

  void _start() {
    setState(_generatePair);
  }


  void _choose({required bool left}) {
    final chosen = left ? _leftNumber! : _rightNumber!;
    final other = left ? _rightNumber! : _leftNumber!;

    setState(() {
      _roundsPlayed++;
      if (chosen > other) {
        _correct++;
      } else {
        _incorrect++;
      }

      if (!_isFinished) {
        _generatePair();
      }
    });
  }

  void _reset() {
    setState(() {
      _roundsPlayed = 0;
      _leftNumber = null;
      _rightNumber = null;
      _correct = 0;
      _incorrect = 0;
    });
  }

  Widget _buildControls() {
    if (!_hasStarted) {
      return GenerateButton(label: 'Generate Number', onPressed: _start);
    }
    if (_isFinished) {
      return GenerateButton(label: 'Play Again', onPressed: _reset);
    }
    return const Text('Tap the box with the higher number');
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Text(
            _isFinished
                ? 'Game Over'
                : 'Round ${_hasStarted ? _roundsPlayed + 1 : 0} / $_maxRounds',
            style: const TextStyle(fontSize: 18),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              NumberBox(
                value: _leftNumber?.toString() ?? '-',
                onTap: _canTapBoxes ? () => _choose(left: true) : null,
              ),
              NumberBox(
                value: _rightNumber?.toString() ?? '-',
                onTap: _canTapBoxes ? () => _choose(left: false) : null,
              ),
            ],
          ),
          const SizedBox(height: 40),
          ResultSection(
            correct: _correct,
            incorrect: _incorrect,
            isFinished: _isFinished,
            hasWon: _hasWon,
          ),
          const SizedBox(height: 30),
          _buildControls(),
        ],
      ),
    );
  }
}