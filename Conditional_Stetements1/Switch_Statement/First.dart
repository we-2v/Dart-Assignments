import 'dart:io';

void main() {
  print(
    "Enter your education level (Highschool, Bachelor, Master, Doctorate): ",
  );
  String input = stdin.readLineSync() ?? "";

  String? level = input.trim().toLowerCase();

  switch (level) {
    case "highschool":
      print("Education Level: Highschool");
      break;

    case "bachelor":
      print("Education Level: Bachelor");
      break;

    case "master":
      print("Education Level: Master");
      break;

    case "doctorate":
      print("Education Level: Doctorate");
      break;

    default:
      print("Unknown education level");
  }
}
