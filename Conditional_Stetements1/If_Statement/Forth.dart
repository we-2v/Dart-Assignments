import 'dart:io';

void main() {
  print(
    "Here are some notes for this program:\n"
    "1. It shoud contain 7 digits\n"
    "2. It just numbers from 0 - 9",
  );
  print("Enter the Password: ");
  while (true) {
    stdout.write("> ");
    String input = stdin.readLineSync()!.trim();
    try {
      int pass = int.parse(input);
      if (pass == 3434343) {
        print("Your Password is correct, welcome.");
        break;
      } else {
        print("Your Password is incorrect, try agian");
      }
    } catch (e) {
      print("Your Password is not valid, try enter numbers");
    }
  }
}
