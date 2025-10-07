import 'package:flutter_test/flutter_test.dart';

import 'package:sadeema_task/features/quiz/domain/entities/question.dart';

void main() {
  group('Question', () {
    test('creates instance with all fields', () {
      final question = Question(
        id: 1,
        text: 'What is 2+2?',
        imageUrl: 'https://example.com/question.jpg',
        choices: const [
          Choice(id: 1, text: '3', isCorrect: false),
          Choice(id: 2, text: '4', isCorrect: true),
        ],
        explanation: 'Basic addition',
      );

      expect(question.id, 1);
      expect(question.text, 'What is 2+2?');
      expect(question.imageUrl, 'https://example.com/question.jpg');
      expect(question.choices.length, 2);
      expect(question.choices[1].isCorrect, true);
      expect(question.explanation, 'Basic addition');
    });

    test('creates instance with minimal fields', () {
      final question = Question(
        id: 1,
        text: 'What is 2+2?',
        choices: const [Choice(id: 1, text: '4', isCorrect: true)],
      );

      expect(question.id, 1);
      expect(question.text, 'What is 2+2?');
      expect(question.imageUrl, isNull);
      expect(question.choices.length, 1);
      expect(question.explanation, isNull);
    });

    test('equality works correctly', () {
      final question1 = Question(
        id: 1,
        text: 'What is 2+2?',
        choices: const [Choice(id: 1, text: '4', isCorrect: true)],
      );
      final question2 = Question(
        id: 1,
        text: 'What is 2+2?',
        choices: const [Choice(id: 1, text: '4', isCorrect: true)],
      );
      final question3 = Question(
        id: 2,
        text: 'What is 2+2?',
        choices: const [Choice(id: 1, text: '4', isCorrect: true)],
      );

      expect(question1, equals(question2));
      expect(question1, isNot(equals(question3)));
    });
  });

  group('Choice', () {
    test('creates instance with all fields', () {
      const choice = Choice(id: 1, text: 'Option 1', isCorrect: true);

      expect(choice.id, 1);
      expect(choice.text, 'Option 1');
      expect(choice.isCorrect, true);
    });

    test('equality works correctly', () {
      const choice1 = Choice(id: 1, text: 'Option 1', isCorrect: true);
      const choice2 = Choice(id: 1, text: 'Option 1', isCorrect: true);
      const choice3 = Choice(id: 2, text: 'Option 1', isCorrect: true);

      expect(choice1, equals(choice2));
      expect(choice1, isNot(equals(choice3)));
    });
  });
}
