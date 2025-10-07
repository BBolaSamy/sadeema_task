import 'package:flutter_test/flutter_test.dart';

import 'package:sadeema_task/features/subjects/domain/entities/subject.dart';

void main() {
  group('Subject', () {
    test('creates instance with all fields', () {
      const subject = Subject(
        id: 1,
        name: 'Mathematics',
        description: 'Math subject',
        imageUrl: 'https://example.com/math.jpg',
        progress: 0.75,
        difficulty: 'Medium',
        customFields: {'level': 'Intermediate'},
      );

      expect(subject.id, 1);
      expect(subject.name, 'Mathematics');
      expect(subject.description, 'Math subject');
      expect(subject.imageUrl, 'https://example.com/math.jpg');
      expect(subject.progress, 0.75);
      expect(subject.difficulty, 'Medium');
      expect(subject.customFields['level'], 'Intermediate');
    });

    test('creates instance with minimal fields', () {
      const subject = Subject(id: 1, name: 'Mathematics');

      expect(subject.id, 1);
      expect(subject.name, 'Mathematics');
      expect(subject.description, isNull);
      expect(subject.imageUrl, isNull);
      expect(subject.progress, isNull);
      expect(subject.difficulty, isNull);
      expect(subject.customFields, isEmpty);
    });

    test('equality works correctly', () {
      const subject1 = Subject(id: 1, name: 'Mathematics');
      const subject2 = Subject(id: 1, name: 'Mathematics');
      const subject3 = Subject(id: 2, name: 'Mathematics');

      expect(subject1, equals(subject2));
      expect(subject1, isNot(equals(subject3)));
    });
  });
}
