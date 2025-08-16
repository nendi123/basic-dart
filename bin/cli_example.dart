// A simple command-line application example

import 'dart:io'; // For stdin/stdout

void main() {
  print('Welcome to the Dart CLI Example!');
  print('================================');
  
  // Simple calculator
  calculatorExample();
  
  // To-do list example
  todoListExample();
}

void calculatorExample() {
  print('\nSimple Calculator');
  print('----------------');
  print('Enter two numbers and an operation (+, -, *, /)');
  
  // Get first number
  stdout.write('Enter first number: ');
  final firstInput = stdin.readLineSync();
  final firstNumber = double.tryParse(firstInput ?? '');
  
  if (firstNumber == null) {
    print('Invalid number: $firstInput');
    return;
  }
  
  // Get second number
  stdout.write('Enter second number: ');
  final secondInput = stdin.readLineSync();
  final secondNumber = double.tryParse(secondInput ?? '');
  
  if (secondNumber == null) {
    print('Invalid number: $secondInput');
    return;
  }
  
  // Get operation
  stdout.write('Enter operation (+, -, *, /): ');
  final operation = stdin.readLineSync();
  
  // Calculate result
  double? result;
  switch (operation) {
    case '+':
      result = firstNumber + secondNumber;
      break;
    case '-':
      result = firstNumber - secondNumber;
      break;
    case '*':
      result = firstNumber * secondNumber;
      break;
    case '/':
      if (secondNumber == 0) {
        print('Error: Cannot divide by zero');
        return;
      }
      result = firstNumber / secondNumber;
      break;
    default:
      print('Invalid operation: $operation');
      return;
  }
  
  print('Result: $firstNumber $operation $secondNumber = $result');
}

void todoListExample() {
  print('\nTo-Do List Manager');
  print('------------------');
  
  final todos = <String>[];
  var running = true;
  
  while (running) {
    // Display menu
    print('\nOptions:');
    print('1. Add a task');
    print('2. View all tasks');
    print('3. Mark task as completed');
    print('4. Exit');
    stdout.write('Enter your choice (1-4): ');
    
    final choice = stdin.readLineSync();
    
    switch (choice) {
      case '1':
        stdout.write('Enter task description: ');
        final task = stdin.readLineSync();
        if (task != null && task.isNotEmpty) {
          todos.add(task);
          print('Task added successfully!');
        } else {
          print('Task cannot be empty!');
        }
        break;
        
      case '2':
        if (todos.isEmpty) {
          print('No tasks available.');
        } else {
          print('\nYour Tasks:');
          for (var i = 0; i < todos.length; i++) {
            print('${i + 1}. ${todos[i]}');
          }
        }
        break;
        
      case '3':
        if (todos.isEmpty) {
          print('No tasks available to mark as completed.');
        } else {
          stdout.write('Enter task number to mark as completed: ');
          final input = stdin.readLineSync();
          final taskNumber = int.tryParse(input ?? '');
          
          if (taskNumber == null || taskNumber < 1 || taskNumber > todos.length) {
            print('Invalid task number!');
          } else {
            final removedTask = todos.removeAt(taskNumber - 1);
            print('Task "$removedTask" marked as completed!');
          }
        }
        break;
        
      case '4':
        print('Thank you for using the To-Do List Manager!');
        running = false;
        break;
        
      default:
        print('Invalid choice. Please enter a number between 1 and 4.');
    }
  }
}