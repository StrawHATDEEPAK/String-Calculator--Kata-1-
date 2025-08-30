import 'package:string_calculator_tdd/utils/negative_exception.dart';

class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    String delimitersPattern = r'[,\n]';
    String numberString = numbers;

    // Check for custom delimiter and multi character delimiter support
    if (numbers.startsWith('//')) {
      final delimiterEnd = numbers.indexOf('\n');
      if (delimiterEnd != -1) {
        final delimiterDef = numbers.substring(2, delimiterEnd);

        // Case 1: Multiple delimiters in square brackets (e.g. //[***][%])
        final bracketMatches = RegExp(r'\[(.+?)\]').allMatches(delimiterDef);
        if (bracketMatches.isNotEmpty) {
          final escapedDelimiters =
              bracketMatches.map((m) => RegExp.escape(m.group(1)!)).toList();
          delimitersPattern = '(${escapedDelimiters.join('|')}|,|\n)';
        } else {
          // Case 2: Single char delimiter (legacy, e.g. //;\n)
          final escapedDelimiter = RegExp.escape(delimiterDef);
          delimitersPattern = '[$escapedDelimiter,\n]';
        }

        numberString = numbers.substring(delimiterEnd + 1);
      }
    }

    var parts = numberString.split(RegExp(delimitersPattern));
    final numbersList = parts
        .where((s) => s.trim().isNotEmpty)
        .map((s) => int.parse(s))
        .where((n) => n <= 1000)
        .toList();

    // Check for negative numbers
    final negatives = numbersList.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      final exception = NegativesNotAllowedException(negatives);
      print(exception);
      throw exception;
    }

    return numbersList.fold(0, (a, b) => a + b);
  }
}
