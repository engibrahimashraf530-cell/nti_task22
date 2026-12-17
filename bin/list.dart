void main() {
 
  List<int> l1 = [1,2,3,4,5,6,7,8,9,10];

  l1.where((element)
   => element % 2 == 0).forEach((element) {
    print(element);
  });
  
  Map<String, int> m1 = {"1": 1, "2": 2, "3": 3, "4": 4, "5": 5, "6": 6, "7": 7, "8": 8, "9": 9, "10": 10};

  m1.entries.where((entry) => entry.value % 2 == 0).forEach((entry) {
   print(entry.value);
  });

}