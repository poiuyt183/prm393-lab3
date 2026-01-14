void main() {
  // Create a stream of numbers 1 to 5
  Stream<int> numberStream = Stream.fromIterable([1, 2, 3, 4, 5]);

  numberStream
    .map((n) => n * n)         // Square the numbers: 1, 4, 9, 16, 25
    .where((n) => n % 2 == 0)  // Keep only even: 4, 16
    .listen((result) {
      print('Stream Output: $result');
    });
}
