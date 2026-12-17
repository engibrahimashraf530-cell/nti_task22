class Person {
  int id;
  String name;
  int _age;

 
  Person(this.id, this.name, this._age);
  

void display() {
  print('ID: $id, Name: $name, Age: $_age');
}

void setAge(int age) {
  _age = age;
}

int getAge() {
  return _age;
}

}
