Future<void> firstTask() async {
  print("Process 1");

  await Future.delayed(Duration(seconds: 2));

  print("Process 2");

  print("Process 3");
}

void main() {
  print("Process 4");

  firstTask();

  print("Process 5");
}