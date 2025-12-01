import 'dart:io';

void main() {
  stdout.write("Enter your order (Pizza, Burger, Shawarma): ");
  String? input = stdin.readLineSync();

  if (input?.toLowerCase() == "pizza") {
    print("You order is Pizza");
  } else if (input?.toLowerCase() == "burger") {
    print("You order is Burger");
  } else if (input?.toLowerCase() == "shawarma") {
    print("You order is Shawarma");
  } else {
    print("Sorry, we don't have this item");
  }
}
