import 'BankAccount .dart';

class SavingAccount extends BankAccount {
  double _interestRate = 0.12; // we can acsess it only by getInterest

  SavingAccount(super.accountNumber, super.accountName, super._balance);

  double getInterest() {
    return getBalance() *
        _interestRate; //because balance is private i can access it only by public getBalance()
  }

  void printSavingInfo() {
    print("+*" * 7);
	super.printAccountInfo();
    print("Interest Rate: $_interestRate");
    print("Interest Amount: ${getInterest()}\n");
  }
}
