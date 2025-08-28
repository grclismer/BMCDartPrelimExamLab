import 'dart:io';

void main () {
    /// System purpose was to able to compute the grades of the studnets
    

    const minGrade = 60.0;  
    const maxGrade = 100.0;
    const assWeight = 0.2;
    const midWeight = 0.3;
    const finalWeight = 0.5;

    stdout.write("Enter your name: ");          // the system asking a a user to imput name of the sutudents
    String? studintName = stdin.readLineSync();

try {
    // On this section is a multiple input of the user or students that only allows a number for the grades   
    stdout.write("Enter your Assignment Score: ");
    double? assignment = double.parse(stdin.readLineSync()!);
    stdout.write("Enter your Midterm Score: "); 
    double? midterm = double.parse(stdin.readLineSync()!);
    stdout.write("Enter your Final Exam Score: "); 
    double? finals = double.parse(stdin.readLineSync()!);
  
    // At this section the varable from the try was going to be called and perform a aritmetic operations to get the final grades
  double finalGrades = (assignment * assWeight) + (midterm * midWeight) + (finals * finalWeight);
  String? message;
  if (finalGrades <= minGrade ) { 
    message = "Failed";
  } else if (finalGrades <= maxGrade){
    message = "Passed";
  }
  // this section is the output of the system where all the input of the user was being printed or display on the output
  print("");
  print("Student Grade Evaluator");    
  print("Student Name: ${studintName}");
  print("Assignment Score: ${assignment}");  
  print("Midterm Score: ${midterm}");
  print("Final Exam Score: ${finals}");
  print("Final Grade: ${finalGrades}");
  print("YOUR REMARKS: ${message}");
  print("");


// this section is a error handling if the user input a string or text on the grades the system will says that enter a valid nuber then terminated
  } catch (e) {
    print("Error: Please enter a valid number for your grades thank you pow!");
 }

}