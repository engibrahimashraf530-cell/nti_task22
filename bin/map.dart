void main(){
  Map system =
{
  'departments': [
    {
      'id': 'dep-A',
      'employees': [
        {
          'id': 1,
          'name': 'ahmed',
          'age': 30,
          'workingYears': 2 
        },
        {
          'id': 2,
          'name': 'Ali',
          'age': 35,
          'workingYears': 1 
        },
      ]
    },
    {
      'id': 'dep-B',
      'employees': [
        {
          'id': 3,
          'name': 'Mohamed',
          'age': 40,
          'workingYears': 5 
        },
        {
          'id': 4,
          'name': 'Omar',
          'age': 50,
          'workingYears': 6 
        },
      ]
    }
  ]

};

for (var department in system['departments']) {
  String departmentId = department['id'];
  for (var employee in department['employees']) {
    String employeeName = employee['name'];
    int workingYears = employee['workingYears'];
    print('$employeeName works for dep: $departmentId for: $workingYears');
  }
}


// solve here
// employeeName works for dep: departmentName for: workingYears
// Ahmed works for dep: dep-A for: 3
  
}