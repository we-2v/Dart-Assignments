import 'dart:io';

void main() {
  print("Enter numbers (type 'exit' to stop):");

  while (true) {
    stdout.write("> ");
    String input = stdin.readLineSync()!;

    if (input.toLowerCase() == 'exit') {
      print("Program ended.");
      break;
    }

    try {
      int number = int.parse(input);

      if (number % 2 == 0)
        print("${number} is Even");
      else
        print("${number} is Odd");
    } catch (e) {
      print("Please enter a valid number!");
    }
  }
}
