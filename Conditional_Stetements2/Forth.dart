import 'dart:io';

void main() {
  // Read the purchase amount
  stdout.write("Enter the purchase amount: ");
  String input = stdin.readLineSync() ?? "";
  double purchase = double.tryParse(input) ?? 0;

  double discount = 0;

  // 2) Calculate the discount based on amount
  if (purchase >= 20000) {
    discount = purchase * 0.12;
  } else if (purchase >= 10000) {
    discount = purchase * 0.07;
  } else {
    // No discount
    discount = 0;
  }

  // Final price after discount
  double finalPrice = purchase - discount;

  // 3) Print the results
  print("Purchase amount: ${purchase}");
  print("Discount value: ${discount}");
  print("Net amount after discount: ${finalPrice}");
}
