

void main() {
  int sum = 0;
  int even = 0;
  int odd = 0;
  for (int i = 0; i <= 10; i ++) {
    print(i);
    sum += i;
    if (i % 2 == 0) {
      even += i;
    } else {
      odd += i;
    }
  }
  print('Sum of numbers from 0 to 10 is: $sum');
  print('Sum of even numbers from 0 to 10 is: $even');
  print('Sum of odd numbers from 0 to 10 is: $odd');
}
