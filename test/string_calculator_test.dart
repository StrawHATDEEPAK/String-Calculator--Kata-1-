import 'package:string_calculator_tdd/string_calculator.dart';
import 'package:test/test.dart';

void main() {
  group('StringCalculator', () {
    final calc = StringCalculator();

    test('empty string returns 0', () {
      expect(calc.add(''), 0);
    });

  });
}