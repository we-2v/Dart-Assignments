import 'dart:io';

void main() {
  // Read the amount of money and return 0 if he skips it
  stdout.write("Enter the amount of money: ");
  String moneyInput = stdin.readLineSync() ?? "";
  double money = double.tryParse(moneyInput) ?? 0;

  // Read the number of months and return 0 if he skips it
  stdout.write("Enter the number of months: ");
  String monthsInput = stdin.readLineSync() ?? "";
  int months = int.tryParse(monthsInput) ?? 0;

  // Check Zakah conditions:
  if (money >= 955000 && months >= 12) {
    double zakah = money * 0.025; //2.5% of the money
    double remaining = money - zakah;

    // Print the Zakah report
    print("\n--- Zakah Report ---");
    print("Zakah amount: ${zakah}");
    print("Remaining amount: ${remaining}");
  } else {
    print("\nNo Zakah.");
  }
}
