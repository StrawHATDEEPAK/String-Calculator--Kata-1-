class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;
    
    var parts = numbers.split(RegExp(r'[,\n]'));
    return parts
        .where((s) => s.trim().isNotEmpty)
        .map((s) => int.parse(s))
        .fold(0, (a, b) => a + b);

  }
}
