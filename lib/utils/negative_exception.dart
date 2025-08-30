class NegativesNotAllowedException implements Exception {
  final List<int> negatives;
  NegativesNotAllowedException(this.negatives);

  @override
  String toString() => 'Negatives not allowed: ${negatives.join(', ')}';
}