import 'package:flutter_test/flutter_test.dart';
import 'package:lr14_testing_app/utils/validators.dart';

void main() {
  group('Validators.validateTitle', () {
    test('повертає null для коректної назви', () {
      expect(Validators.validateTitle('Valid Title'), isNull);
    });

    test('помилка для порожньої назви', () {
      expect(Validators.validateTitle(''), 'Title cannot be empty');
    });

    test('помилка для null', () {
      expect(Validators.validateTitle(null), 'Title cannot be empty');
    });

    test('помилка для короткої назви', () {
      expect(Validators.validateTitle('Ab'),
          'Title must be at least 3 characters');
    });
  });

  group('Validators.validateEmail', () {
    test('null для коректного email', () {
      expect(Validators.validateEmail('test@example.com'), isNull);
    });

    test('помилка для некоректного email', () {
      expect(Validators.validateEmail('invalid-email'), 'Invalid email format');
    });

    test('помилка для порожнього email', () {
      expect(Validators.validateEmail(''), 'Email cannot be empty');
    });
  });

  group('Validators.isTaskOverdue', () {
    test('true для дати в минулому', () {
      final past = DateTime.now().subtract(const Duration(days: 1));
      expect(Validators.isTaskOverdue(past), isTrue);
    });

    test('false для дати в майбутньому', () {
      final future = DateTime.now().add(const Duration(days: 1));
      expect(Validators.isTaskOverdue(future), isFalse);
    });
  });
}
