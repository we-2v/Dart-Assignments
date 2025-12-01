import 'dart:io';

void main() {
  // Read student name
  stdout.write("Student name: ");
  String name = stdin.readLineSync() ?? "";
  if (name == "") {
    print("You do not write a name.");
    return;
  }

  /* Read 3 subjects grades and return 0 if the
        user skips it  */
  stdout.write("Enter the grade for subject1: ");
  int sub1 = int.tryParse(stdin.readLineSync() ?? "") ?? 0;

  stdout.write("Enter grade for subject2: ");
  int sub2 = int.tryParse(stdin.readLineSync() ?? "") ?? 0;

  stdout.write("Enter grade for subject3: ");
  int sub3 = int.tryParse(stdin.readLineSync() ?? "") ?? 0;

  // Calculate total & average
  int total = sub1 + sub2 + sub3;
  double average = total / 3;

  // Print the report
  print(
    "\nStudent Report:\n"
    "Student Name : ${name}\n"
    "Subject 1    : ${sub1}\n"
    "Subject 2    : ${sub2}\n"
    "Subject 3    : ${sub3}\n"
    "Total        : ${total}\n"
    "Average      : ${average}",
  );

  if (sub1 >= 50 && sub2 >= 50 && sub3 >= 50) {
    print("Result       : PASS");
  } else {
    print("Result       : FAIL");
  }
}
