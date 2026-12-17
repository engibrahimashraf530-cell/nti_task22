  void main() {
  List<int> numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

  int evenCount = numbers.where((n) => n % 2 == 0).length;

  int oddCount = numbers.where((n) => n % 2 != 0).length;

  print('Even Count = $evenCount');
  print('Odd Count = $oddCount');
}
