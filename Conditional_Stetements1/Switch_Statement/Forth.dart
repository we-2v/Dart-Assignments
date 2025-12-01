import 'dart:io';

void main() {
  stdout.write("Enter the first number: ");
  double? num1 = double.tryParse(stdin.readLineSync() ?? "");

  stdout.write("Enter the second number: ");
  double? num2 = double.tryParse(stdin.readLineSync() ?? "");

  if ((num1 == null) || (num2 == null)) {
    print("You have an invalid number!");
    return;
  }

  stdout.write("Enter the operator (+,-,*,/): ");
  String oper = stdin.readLineSync() ?? "";

  switch (oper) {
    case "+":
      print("Result of num1 + num2 = ${num1 + num2}");
      break;

    case "-":
      print("Result of num1 - num2 = ${num1 - num2}");
      break;

    case "*":
      print("Result of num1 * num2 = ${num1 * num2}");
      break;

    case "/":
      print("Result of num1 / num2 = ${num1 / num2}");
      break;

    default:
      print("You enter an invalid operator");
  }
}
