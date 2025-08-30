import 'package:string_calculator_tdd/string_calculator.dart';
import 'package:test/test.dart';

void main() {
  group('StringCalculator', () {
    final calc = StringCalculator();

    test('empty string returns 0', () {
      expect(calc.add(''), 0);
    });

    test('single number returns the number', () {
      expect(calc.add('1'), equals(1));
    });

    test('two numbers comma separated', () {
      expect(calc.add('1,5'), equals(6));
    });

    test('multiple numbers', () {
      expect(calc.add('1,2,3,4'), equals(10));
    });
    
    test('handles newlines and commas', () {
      expect(calc.add('1\n2,3'), equals(6));
    });
  });
}