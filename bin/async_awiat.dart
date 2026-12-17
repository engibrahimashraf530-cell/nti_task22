void main() async {
  print('process 01');
  print('process 03');
  print('process 05');
 await Future.delayed(Duration(seconds: 3));
  print('process 02');
  print('process 04');
  print('process 06');
}