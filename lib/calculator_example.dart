// Example file demonstrating how to use the calculator library

// Import the calculator library
import 'calculator.dart';

void main() {
  print('Calculator Library Example');
  print('=========================');
  
  // Create an instance of the Calculator class
  final calculator = Calculator();
  
  // Test the calculator methods
  final a = 10.0;
  final b = 5.0;
  
  print('Using values: a = $a, b = $b');
  print('Addition: ${calculator.add(a, b)}');
  print('Subtraction: ${calculator.subtract(a, b)}');
  print('Multiplication: ${calculator.multiply(a, b)}');
  print('Division: ${calculator.divide(a, b)}');
  print('Power: ${calculator.power(a, 2)}');
  
  // Error handling example
  try {
    print('\nTrying to divide by zero:');
    print(calculator.divide(a, 0));
  } catch (e) {
    print('Caught exception: $e');
  }
  
  // Using the calculator with user input
  print('\nYou can modify this example to accept user input using:');
  print('import \'dart:io\';');
  print('String input = stdin.readLineSync();');
  print('double number = double.parse(input);');
}