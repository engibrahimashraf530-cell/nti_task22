
class Employee {
  String name;
  double salary;

  Employee({
    required this.name,
    required this.salary,
  });

  void work() {
    print("Employee is working");
  }
  void howtoWork(Employee e) {
    e.work();
  }
}

class Developer extends Employee {
  String programmingLanguage;

  Developer({
    required super.name,
    required super.salary,
    required this.programmingLanguage,
  });

  @override
  void work() {
    print("Developer is writing code");
  }
}

class Designer extends Employee {
  String designTool;

  Designer({
    required super.name,
    required super.salary,
    required this.designTool,
  });

  @override
  void work() {
    print("Designer is designing");
  }
}

void main() {

  Employee e1 =Employee(name: "Ahmed", salary: 5000);
  Developer d1 = Developer(name: "Ali", salary: 10000, programmingLanguage: "Dart");
  Designer des1 = Designer(name: "Omar", salary: 8000, designTool: "Figma");

  Employee em1 = Employee(
    name: "Ahmed",
    salary: 5000,
  );

  Developer dev1 = Developer(
    name: "Ali",
    salary: 10000,
    programmingLanguage: "Dart",
  );

  Designer desi1 = Designer(
    name: "Omar",
    salary: 8000,
    designTool: "Figma",
  );

  em1.work();
  dev1.work();
  desi1.work();

  print("********************************");
  
  e1.howtoWork(e1);
  d1.howtoWork(d1);
  des1.howtoWork(des1);
}
