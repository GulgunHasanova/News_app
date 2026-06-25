import 'package:flutter_test/flutter_test.dart';
import 'package:news/core/utils/reading_time_calculator.dart';

void main() {
  group('ReadingTimeCalculator', () {
    test('returns 1 min read for empty content', () {
      final result = ReadingTimeCalculator.calculate('', '');
      expect(result, '1 min read');
    });

    test('calculates correct time for longer content', () {
      final content = List.generate(400, (index) => 'word').join(' ');
      final result = ReadingTimeCalculator.calculate(content, '');
      expect(result, '2 min read');
    });
  });
}
