import 'dart:io';

void main() {
  List<Students> students = [];
  int id;
  String name;
  String migor;
  double marks;
  String options;
  int searchCount = 0;

  while (true) {
    print("\nEnter (a) to add new students or Enter (d) to show all students or Enter (s) to search or Enter (r) to remove any student or Enter (e) to edit any student or any other key to exit :)");
    options = stdin.readLineSync()!;

    if (options == "a") {
      print("Enter Student ID ");
      id = int.tryParse(stdin.readLineSync()!)!;
      print("Enter student Name ");
      name = stdin.readLineSync()!;
      print("Enter student Migor ");
      migor = stdin.readLineSync()!;
      print("Enter student Marks ");
      marks = double.tryParse(stdin.readLineSync()!)!;
      Students s1 = Students();

      s1.addStudents(id, name, migor, marks);
      students.add(s1);
    } else if (options == "s") {
      print(
        "Enter (i) to ID \n Enter (n) to Name \n Enter (m) to migor \n Enter (mr) to Marks :)",
      );
      String searchOption;
      searchOption = stdin.readLineSync()!;
      print("Enter the word you want to search ");
      String word;
      word = stdin.readLineSync()!;

      if (students.isEmpty) {
        print("NO Data Found");
      } else {
        if (searchOption == "i") {
          for (int i = 0; i < students.length; i++) {
            if (students[i].searchByID().toString() == word) {
              searchCount++;
              students[i].displayStudentsInfo();
            }
          }
          if (searchCount == 0) print("no data for your search");
          else searchCount =0;
        } else if (searchOption == "n") {
          for (int i = 0; i < students.length; i++) {
            if (students[i].searchByName() == word) {
              searchCount++;
              students[i].displayStudentsInfo();
            }
          }
          if (searchCount == 0) print("no data for your search");
          else searchCount =0;
        } else if (searchOption == "m") {
          for (int i = 0; i < students.length; i++) {
            if (students[i].searchByMigor() == word) {
              searchCount++;
              students[i].displayStudentsInfo();
            }
          }
          if (searchCount == 0) print("no data for your search");
          else searchCount =0;
        } else if (searchOption == "mr") {
          for (int i = 0; i < students.length; i++) {
            if (students[i].searchByMarks() == double.tryParse(word)) {
              searchCount++;
              students[i].displayStudentsInfo();
            }
          }
          if (searchCount == 0) print("no data for your search");
          else searchCount =0;

        } else {
          print("there is wrong");
        }
      }
    } else if (options == "d") {
      for (int i = 0; i < students.length; i++) {
        students[i].displayStudentsInfo();
      }
    }
    else if (options == "r"){
      print(
        "Enter\n(i) to remove by ID \n(n) to remove by Name \n(m) to remove by migor \n(mr) to remove by Marks :)",
      );
      String? removeBy = stdin.readLineSync();
      print("Enter the detail that you want to remove ");
      String? detail = stdin.readLineSync();

      if (students.isEmpty) {
        print("NO Data Found");
      } else {
        if (removeBy == "i") {
          for (int i = students.length - 1; i >= 0; i--) {
            if (students[i].searchByID().toString() == detail) {
              searchCount++;
              students[i].displayStudentsInfo();
              print("Do u want to remove this student (yes/y) or (no/n)");
              String? answer = stdin.readLineSync();
              if (answer=="yes" || answer=="y") {
                students.remove(students[i]);
                print("Deleted successfully");
              } else {
                print("Not deleted successfully");}
            }
          }
          if (searchCount == 0) print("no data for deleted");
          else searchCount =0;
        } else if (removeBy == "n") {
          for (int i = students.length - 1; i >= 0; i--) {
            if (students[i].searchByName() == detail) {
              searchCount++;
              students[i].displayStudentsInfo();
              print("Do u want to remove this student (yes/y) or (no/n)");
              String? answer = stdin.readLineSync();
              if (answer=="yes" || answer=="y") {
                students.removeAt(i);
                print("Deleted successfully");
              } else {
                print("Not deleted successfully");}
            }
          }
          if (searchCount == 0) print("no data for deleted");
          else searchCount =0;
        } else if (removeBy == "m") {
          for (int i = students.length - 1; i >= 0; i--) {
            if (students[i].searchByMigor() == detail) {
              searchCount++;
              students[i].displayStudentsInfo();
              print("Do u want to remove this student (yes/y) or (no/n)");
              String? answer = stdin.readLineSync();
              if (answer=="yes" || answer=="y") {
                students.removeAt(i);
                print("Deleted successfully");
              } else {
                print("Not deleted successfully");}
            }
          }
          if (searchCount == 0) print("no data for deleted");
          else searchCount =0;
        } else if (removeBy == "mr") {
          for (int i = students.length - 1; i >= 0; i--) {
            if (students[i].searchByMarks() == double.tryParse(detail!)) {
              searchCount++;
              students[i].displayStudentsInfo();
              print("Do u want to remove this student (yes/y) or (no/n)");
              String? answer = stdin.readLineSync();
              if (answer=="yes" || answer=="y") {
                students.removeAt(i);
                print("Deleted successfully");
              } else {
                print("Not deleted successfully");}
            }
          }
          if (searchCount == 0) print("no data for deleted");
          else searchCount =0;

        } else {
          print("there is wrong");
        }
      }
    
    } else if (options == "e") {
      print("Enter the ID of the student you want to edit:");
      int? editID = int.tryParse(stdin.readLineSync() ?? '');

      if (editID == null) {
        print("Invalid ID entered.");
      } else {
        for (int i = 0; i < students.length; i++) {
          if (students[i].searchByID() == editID) {
            Students studentToEdit = Students();
            studentToEdit = students[i];
            print("Student found:");
            studentToEdit.displayStudentsInfo();

            print("\nSelect to edit:");
            print("(i) for ID, (n) for name, (m) for major, (mr) for marks");
            String? fieldOption = stdin.readLineSync();

            if (fieldOption == "i") {
              print("Enter new Student ID:");
              int? newID = int.tryParse(stdin.readLineSync()!);
              if (newID != null) {
                studentToEdit.sID = newID;
                print("ID updated successfully");
              } else {
                print("Invalid ID");
              }
            } else if (fieldOption == "n") {
              print("Enter new Student Name:");
              studentToEdit.sName = stdin.readLineSync();
              print("Name updated successfully");
            } else if (fieldOption == "m") {
              print("Enter new Student Major:");
              studentToEdit.sMigor = stdin.readLineSync();
              print("Major updated successfully");
            } else if (fieldOption == "mr") {
              print("Enter new Student Marks:");
              double? newMark = double.tryParse(stdin.readLineSync()!);
              if (newMark != null) {
                studentToEdit.sMarks = newMark;
                print("Marks updated successfully");
              } else {
                print("Invalid Marks");
              }
            } else {
              print("Invalid option");
            }
            print("Updated student info:");
            studentToEdit.displayStudentsInfo();
              break;
          }else {
          print("Student with ID $editID not found");
          }
        }
      }
    } else{
      break;
   }
  }
}

class Students {
  int? sID;
  String? sName;
  String? sMigor;
  double? sMarks;

  addStudents(id, name, migor, marks) {
    this.sID = id;
    this.sName = name;
    this.sMigor = migor;
    this.sMarks = marks;
  }

  searchByID() {
    return sID;
  }

  searchByName() {
    return sName;
  }

  searchByMigor() {
    return sMigor;
  }

  searchByMarks() {
    return sMarks;
  }

  displayStudentsInfo() {
    print("=" * 40);
    print("Sudent ID : ${sID}");
    print("Sudent Name :  ${sName}");
    print("Sudent Migor ${sMigor}");
    print("Sudent Marks ${sMarks}");
    print("=" * 40);
  }
}
