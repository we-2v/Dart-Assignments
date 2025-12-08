class BankAccount {
  int accountNumber;
  String accountName;
  double _balance; // we can access it by getBalance()

  BankAccount(this.accountNumber, this.accountName, this._balance);

  double getBalance() => _balance;

  void printAccountInfo() {
    print("My Account Number: $accountNumber");
    print("My Account Name: $accountName");
    print("My Balance: $_balance");
  }
}
