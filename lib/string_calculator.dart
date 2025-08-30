class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;
    
    var parts = numbers.split(',');
    return parts.map((s) => int.parse(s)).fold(0, (a, b) => a + b);
  }
}
