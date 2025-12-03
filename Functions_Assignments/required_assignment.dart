import 'dart:io';

int balance = 25000; //As default
int count = 1;
int withdrawPerDay = 0;

void main() {
  start("");
}

void start(String again) {
  //Show the menu to the user
  stdout.write("""you can select an operation from this menu ${again}:
  1. Show balance
  2. Deposit
  3. Withdraw
  4. Exit
  Hint: Enter the number of the operation or the word.
> """);

  /*To receive the operation and close the program if
    the use doesn't select anything */
  String operation = stdin.readLineSync() ?? "";
  if (operation == "") {
    print("You don't choose any operation.");
    return;
  }

  switch (operation.trim().toLowerCase()) {
    case "1" || "show balance" || "show" || "balance":
      showBalance("");
      break;

    case "2" || "deposit":
      deposit();
      break;

    case "3" || "withdraw":
      withdraw();
      break;

    case "4":
      Exit();
      break;

    default:
      print("Your operation is out of the menu.");
      start("");
  }
}

void showBalance(String situation) {
  print("\nYour balance" + situation + " is: $balance");
  print("\nIf you like to make a change,");
  start("again"); // To show the menu again and write a word 'again' in it
}

void deposit() {
  print("\nHow much money do you want to deposit?");

  /* Receive numbers. If user enter string or nothing, the
    system will put 0 */
  int depositMoney = int.tryParse(stdin.readLineSync() ?? "") ?? 0;

  if (depositMoney == 0) {
    print("You do not deposit anything");
    showBalance("");
  } else {
    stdout.write("\nEnter yes to contenue: yes (y) | no (n): ");
    String yesNo = stdin.readLineSync() ?? "no";
    if (yesNo.toLowerCase() == "y" || yesNo.toLowerCase() == "yes") {
      print("The operation has been successful");
      balance += depositMoney;
      showBalance(" now"); // To show the balance after change
    } else {
      print("The operation has been faild");
      showBalance(""); // To show the balance before change
    }
  }
}

void withdraw() {
  print("""\nMake shure:
  1. You cannot withdraw more than your balance
  2. Daily withdrawal limit is 3 times
  3. You can withdraw up to 50000 per transaction
  4. The maximum amount you can withdraw in a day is 120000

How much money will be withdraw?""");

  /* Receive numbers. If user enter string or nothing, the
    system will put 0 */
  int withDraw = int.tryParse(stdin.readLineSync() ?? "") ?? 0;

  if (withDraw.abs() == 0) {
    print("You have not withdrawn anything");
    showBalance("");
  } else if (withDraw.abs() <= balance && withdrawPerDay <= 120000) {
    if (count <= 3) {
      if (withDraw.abs() <= 50000) {
        if ((withdrawPerDay + withDraw.abs()) <= 120000) {
          stdout.write("\nAre you shure: yes (y) | no (n): ");
          String yesNo = stdin.readLineSync() ?? "no";
          if (yesNo.toLowerCase() == "y" || yesNo.toLowerCase() == "yes") {
            print("The operation has been successful");
            withdrawPerDay += withDraw.abs();
            count++;
            balance -= withDraw.abs();
            showBalance(" now"); // To show the balance after change
          } else {
            print("The operation has been faild");
            showBalance(""); // To show the balance before change
          }
        } else {
          print(
            "Sorry, The maximum amount you can withdraw in a day is 120000\n"
            "and you have withdrawn ${withdrawPerDay} so far\n",
          );
          print(
            "You still have: ${120000 - withdrawPerDay} to withdraw\n"
            "and your balance is: $balance",
          );
          withdraw();
        }
      } else {
        print("Sorry, you can withdraw up to 50000 per transaction");
        withdraw();
      }
    } else {
      print("Sorry, the daily withdrawal limit is 3 times");
      start("again");
    }
  } else {
    print("You cannot withdraw more than your balance");
    showBalance("");
  }
}

void info() {
  if (count <= 3) print("""You can""");
}

void Exit() {
  return; //To exit and close the program
}
