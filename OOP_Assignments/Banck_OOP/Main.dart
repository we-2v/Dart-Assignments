//import 'BankAccount .dart'; i don't use it because i don't create any object
import 'SavingAccount.dart';
import 'CheckingAccount .dart';
import 'dart:io';

void main() {
  SavingAccount s = SavingAccount(666, "Shehab", 5000);
  s.printSavingInfo();

  CheckingAccount c = CheckingAccount(777, "Ahmed", 8000);

  stdout.write("How much money do you want to deposit? ");
  double depositMoney = double.tryParse(stdin.readLineSync() ?? "5000") ?? 5000;
  c.deposit(depositMoney);

  stdout.write("How much money will be withdraw? ");
  double withdrawMoney =
      double.tryParse(stdin.readLineSync() ?? "2000") ?? 2000;
  c.withdraw(withdrawMoney);
  c.printCheckingInfo();
}
