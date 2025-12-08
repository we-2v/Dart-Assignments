import 'BankAccount .dart';

class CheckingAccount extends BankAccount {
  double _amount = 0.0;

  CheckingAccount(super.accountNumber, super.accountName, super._balance);

  void deposit(double value) {
    _amount += value;
    print("Deposited: $value");
  }

  void withdraw(double value) {
    if (value <= _amount) {
      _amount -= value;
      print("Withdrawn: $value\n");
    } else {
      print("Invalid amount\n");
    }
  }

  void printCheckingInfo() {
    print("+*" * 7);
	super.printAccountInfo();
    print("Amount Available: $_amount");
  }
}
