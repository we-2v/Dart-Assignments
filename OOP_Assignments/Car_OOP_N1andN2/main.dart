import 'Car_n1.dart';
import 'Car_n2.dart';
import 'dart:io';

void main() {
  print("""Which car information do you want?
  1. for car_n1
  2. for car_n2
  """);
  int choose = int.tryParse(stdin.readLineSync() ?? "1") ?? 1;
  switch (choose) {
    case 1:
      car1();
    //breack; if fact here in dart we don't nead to write it
    // except if there is nothing after case "":
    case 2:
      car2();
    default:
      print("Enter a valid number");
  }
}

void car1() {
  Car_n1 car1_n1 = Car_n1("Tesla", true, 5, 44990, 2020);
  car1_n1.gitCarInfo();

  stdout.write("Enter the brand: ");
  String barnd = stdin.readLineSync() ?? "Toyota";

  stdout.write("Enter the year issue: ");
  int year = int.tryParse(stdin.readLineSync() ?? "2023") ?? 2023;

  stdout.write("Enter number of passengers in this car: ");
  int passengerCapacity = int.tryParse(stdin.readLineSync() ?? "5") ?? 5;

  stdout.write("Enter the price of the car: ");
  double price = double.tryParse(stdin.readLineSync() ?? "15000") ?? 15000;

  bool isElectric;
  stdout.write("Is this brand electric (yes or no)? ");
  String is_Electric = stdin.readLineSync() ?? "no";
  if (is_Electric.toLowerCase() == "yes" || is_Electric.toLowerCase() == "y")
    isElectric = true;
  else
    isElectric = false;

  Car_n1 car2_n1 = Car_n1(barnd, isElectric, passengerCapacity, price, year);
  car2_n1.gitCarInfo();
}

void car2() {
  Car_n2 car1_n2 = Car_n2(777, "Toyota", "Sedan", 30000);
  Car_n2 car2_n2 = Car_n2(666, "Jeep", "SUV", 45000);

  print("this data before any change\n");
  car1_n2.getCarInfo();
  car2_n2.getCarInfo();

  print("=" * 15);

  car1_n2.setName("Corolla");
  car1_n2.setType("SUV");
  car1_n2.setPrice(25000);

  car2_n2.setName("Mersedes");
  car2_n2.setType("4x4");
  car2_n2.setPrice(48000);

  print("this data after using setter functions\n");
  car1_n2.getCarInfo();
  car2_n2.getCarInfo();

  print("=" * 15);
  //if we want to print any attributes we can use getter functions
  double? totalPrice = car2_n2.getTotalPrice();
  print("here is the total price $totalPrice\n");
}
