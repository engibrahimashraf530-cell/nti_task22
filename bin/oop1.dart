import 'oop.dart';

void main() {
  Person p1 = Person(1, "John", 0);
  
  p1.setAge(25);
  p1.display();

  Person p2 = Person(2, "Alice", 0);
  p2.setAge(28);
  
  p2.display();  
}