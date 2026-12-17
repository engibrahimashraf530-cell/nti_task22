import 'dart:io';

void main() {
  const int size = 5;

  List<List<String>> seats =
      List.generate(size, (_) => List.filled(size, 'E'));

  Map<String, Map<String, String>> bookings = {};

  print('Welcome To Our Theater');

  while (true) {
    print('\npress 1 to book new seat');
    print('press 2 to show the theater seats');
    print('press 3 to show users data');
    print('press 4 to exit');

    stdout.write('input=>');
    String? choice = stdin.readLineSync();

    if (choice == '1') {
      stdout.write("Enter row (1-5) or 'exit' to quit: ");
      String? rowInput = stdin.readLineSync();

      if (rowInput == null || rowInput.toLowerCase() == 'exit') {
        continue;
      }

      int? row = int.tryParse(rowInput);

      if (row == null || row < 1 || row > size) {
        print('Invalid row.');
        continue;
      }

      stdout.write('Enter column (1-5): ');
      int? column = int.tryParse(stdin.readLineSync() ?? '');

      if (column == null || column < 1 || column > size) {
        print('Invalid column.');
        continue;
      }

      if (seats[row - 1][column - 1] == 'B') {
        print('This seat is already booked.');
        continue;
      }

      stdout.write('Enter your name: ');
      String name = stdin.readLineSync() ?? '';

      stdout.write('Enter your phone number: ');
      String phone = stdin.readLineSync() ?? '';

      seats[row - 1][column - 1] = 'B';

      bookings['$row,$column'] = {
        'name': name,
        'phone': phone,
      };

      print('Seat booked successfully!');

    } else if (choice == '2') {

      print('Theater Seats:');

      for (var row in seats) {
        print(row.join(' '));
      }

    } else if (choice == '3') {

      print('\nUsers Booking Details:');

      if (bookings.isEmpty) {
        print('No bookings yet.');
      } else {
        bookings.forEach((seat, user) {
          print('Seat $seat: ${user['name']} - ${user['phone']}');
        });
      }

    } else if (choice == '4') {

      // Show theater seats before exit
      print('\nTheater Seats:');

      for (var row in seats) {
        print(row.join(' '));
      }

      // Show booking details before exit
      print('\nUsers Booking Details:');

      if (bookings.isEmpty) {
        print('No bookings yet.');
      } else {
        bookings.forEach((seat, user) {
          print('Seat $seat: ${user['name']} - ${user['phone']}');
        });
      }

      print('\nSee You Back');
      break;

    } else {
      print('Invalid choice.');
    }
  }
}