import 'package:string_calculator_tdd/string_calculator.dart';
import 'package:string_calculator_tdd/utils/negative_exception.dart';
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

    test('custom delimiter with semicolon', () {
      expect(calc.add('//;\n1;2'), equals(3));
    });

    test('custom delimiter with dash', () {
      expect(calc.add('//-\n4-5-1'), equals(10));
    });

    test('custom delimiter with special character', () {
      expect(calc.add('//*\n3*3*4'), equals(10));
    });

    test('custom delimiter with multiple digits', () {
      expect(calc.add('//:\n10:20:30'), equals(60));
    });

    test('custom delimiter with numbers and empty', () {
      expect(calc.add('//,\n'), equals(0));
    });

    test('custom delimiter works with single value', () {
      expect(calc.add('//x\n42'), equals(42));
    });

    test('custom delimiter should not break regular delimiter scenarios', () {
      expect(calc.add('//;\n1;2,3'), equals(6));
    });

    test('does not use old delimiter when custom specified', () {
      expect(calc.add('//;\n1,2;3'), equals(6));
    });

    test(
      "negative numbers throws exception",
      () {
        expect(() => calc.add("1,-2,-3"),
            throwsA(isA<NegativesNotAllowedException>()));
      },
    );

    test('numbers bigger than 1000 are ignored', () {
      expect(calc.add('2,1001'), equals(2));
      expect(calc.add('1000,1001,6'), equals(1006));
      expect(calc.add('1234,999,1'), equals(1000));
    });

    test('multi-character delimiter with brackets', () {
      expect(calc.add('//[***]\n1***2***3'), equals(6));
    });

    test('multi-character alphabetic delimiter', () {
      expect(calc.add('//[abc]\n4abc3abc2'), equals(9));
    });

    test('multi-character delimiter with symbols', () {
      expect(calc.add('//[%%]\n2%%3%%5'), equals(10));
    });
    
    test('supports multiple delimiters', () {
      expect(calc.add("//[*][%]\n1*2%3"), equals(6));
      expect(calc.add("//[***][%%]\n6***2%%1"), equals(9));
    });

    test('works with numbers and default delimiters', () {
      expect(calc.add("1,2\n3"), equals(6));
    });

  });
}
