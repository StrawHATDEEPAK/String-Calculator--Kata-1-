class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;
    
    String delimitersPattern = r'[,\n]';
    String numberString = numbers;

    // Check for custom delimiter at the start
    if (numbers.startsWith('//')) {
      final delimiterEnd = numbers.indexOf('\n');
      if (delimiterEnd != -1) {
        final delimiter = numbers.substring(2, delimiterEnd);
        // Escape special regex chars for safe splitting
        final escapedDelimiter = RegExp.escape(delimiter);
        delimitersPattern = '[$escapedDelimiter,\n]';
        // The rest of the string after the newline is the number string
        numberString = numbers.substring(delimiterEnd + 1);
      }
    }

    var parts = numberString.split(RegExp(delimitersPattern));
    return parts
        .where((s) => s.trim().isNotEmpty)
        .map((s) => int.parse(s))
        .fold(0, (a, b) => a + b);

  }
}
