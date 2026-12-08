import 'dart:math';

class GameModel {
  final Random _random = Random();

  int leftNumber = 0;
  int rightNumber = 0;
  int correctAnswers = 0;
  int incorrectAnswers = 0;
  int round = 0;
  String message = 'Choose the bigger number';
  bool isFinished = false;

  GameModel() {
    _generateNumbers();
  }

  void _generateNumbers() {
    leftNumber = _random.nextInt(100) + 1;
    rightNumber = _random.nextInt(100) + 1;

    while (leftNumber == rightNumber) {
      rightNumber = _random.nextInt(100) + 1;
    }
  }

  void chooseNumber(bool choseLeft) {
    if (isFinished) return;

    final chosenNumber = choseLeft ? leftNumber : rightNumber;
    final biggerNumber = max(leftNumber, rightNumber);
    round++;
    if (chosenNumber == biggerNumber) {
      correctAnswers++;
    } else {
      incorrectAnswers++;
    }

    if (round == 10) {
      isFinished = true;
      message = correctAnswers > incorrectAnswers
          ? 'You win! Great job.'
          : 'You lose. Try again!';
      return;
    }

    _generateNumbers();
  }

  void startAgain() {
    round = 0;
    correctAnswers = 0;
    incorrectAnswers = 0;
    isFinished = false;
    message = 'Choose the bigger number';
    _generateNumbers();
  }
}
