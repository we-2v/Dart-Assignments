import 'dart:io';

void main() {
  stdout.write("Enter month number (1-12): ");
  String input = stdin.readLineSync() ?? "";

  int? month = int.tryParse(input);

  if (month == null) {
    print("Invalid number!");
    return;
  }

  switch (month) {
    case 12 || 1 || 2:
      print("Winter season");
      break;
    case 3 || 4 || 5:
      print("Spring season");
      break;
    case 6 || 7 || 8:
      print("Summer season");
      break;
    case 9 || 10 || 11:
      print("Automn season");
      break;

    default:
      print("Invalid month number. Must be between 1 and 12.");
  }
}
