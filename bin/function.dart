void main(){
  print(ms1(1, name: "Ibrahim", age: 21, email: "eng.ibrahimashraf530@gmail.com"));
}

String ms1( int id,{required String name, int? age ,required String email}) {
  return "ID: $id, Name: $name, Age: $age, Email: $email";
}