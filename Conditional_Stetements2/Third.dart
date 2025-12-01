import 'dart:io';

void main() {
  // Read the basic salary
  stdout.write("Enter the basic salary: ");
  String salaryInput = stdin.readLineSync() ?? "";
  double basicSalary = double.tryParse(salaryInput) ?? 0;

  // Read the number of overtime hours
  stdout.write("Enter overtime hours: ");
  String hoursInput = stdin.readLineSync() ?? "";
  int hoursNum = int.tryParse(hoursInput) ?? 0;

  double hourlyWage = basicSalary * 0.012; //1.2% of the basic salary

  // Print hourly wage
  print("\nHourly wage: ${hourlyWage}");

  // Calculate and print the net salary result
  double overtimePay = hourlyWage * hoursNum;
  double netSalary = basicSalary + overtimePay;
  print("Net salary: ${netSalary}");
}
