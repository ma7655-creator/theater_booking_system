import 'dart:io';

void main() {
  const int rows = 5;
  const int cols = 5;

  List<List<String>> seats = List.generate(
    rows,
    (_) => List.filled(cols, 'E'),
  );

  Map<String, Map<String, String>> bookings = {};

  print('"Welcome To Our Theater"');

  while (true) {
    print('\npress 1 to book new seat');
    print('press 2 to show the theater seats');
    print('press 3 to show users data');
    print('press 4 to exit');
    stdout.write('input=>');

    String? choice = stdin.readLineSync()?.trim();

    if (choice == '1') {
      stdout.write("Enter row (1-5) or 'exit' to quit: \ninput=>");
      String? rowInput = stdin.readLineSync()?.trim();

      if (rowInput == null || rowInput.toLowerCase() == 'exit') {
        continue;
      }

      int? row = int.tryParse(rowInput);
      if (row == null || row < 1 || row > rows) {
        print('Invalid row! Please enter a number between 1 and 5.');
        continue;
      }

      stdout.write('Enter column (1-5): \ninput=>');
      int? col = int.tryParse(stdin.readLineSync()?.trim() ?? '');
      if (col == null || col < 1 || col > cols) {
        print('Invalid column! Please enter a number between 1 and 5.');
        continue;
      }

      if (seats[row - 1][col - 1] == 'B') {
        print('Sorry, this seat is already booked!');
        continue;
      }

      stdout.write('Enter your name: \ninput=>');
      String name = stdin.readLineSync()?.trim() ?? '';

      stdout.write('Enter your phone number: \ninput=>');
      String phone = stdin.readLineSync()?.trim() ?? '';

      seats[row - 1][col - 1] = 'B';
      String seatKey = '$row,$col';
      bookings[seatKey] = {
        'name': name,
        'phone': phone,
      };

      print('Seat booked successfully!');
    } else if (choice == '2') {
      printSeats(seats);
    } else if (choice == '3') {
      printBookings(bookings);
    } else if (choice == '4') {
      printSeats(seats);
      printBookings(bookings);
      print('\n"See You Back"');
      break;
    } else {
      print('Invalid choice, please press 1, 2, 3, or 4.');
    }
  }
}

void printSeats(List<List<String>> seats) {
  print('Theater Seats:');
  for (var row in seats) {
    print(row.join(' '));
  }
}

void printBookings(Map<String, Map<String, String>> bookings) {
  print('\nUsers Booking Details:');
  if (bookings.isEmpty) {
    print('No bookings yet.');
    return;
  }
  bookings.forEach((seat, data) {
    print('Seat $seat: ${data['name']} - ${data['phone']}');
  });
}
