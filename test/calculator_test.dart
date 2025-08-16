// Example test file for the calculator library
// To run tests, you would need to add the test package to your pubspec.yaml
// and run: dart test

// This is just for demonstration purposes

import '../lib/calculator.dart';

// In a real project with the test package, you would use:
// import 'package:test/test.dart';

void main() {
  // Simple manual testing without the test package
  testCalculator();
}

void testCalculator() {
  print('Running calculator tests...');
  
  final calculator = Calculator();
  
  // Test addition
  assert(calculator.add(2, 3) == 5, 'Addition test failed');
  print('✓ Addition test passed');
  
  // Test subtraction
  assert(calculator.subtract(5, 3) == 2, 'Subtraction test failed');
  print('✓ Subtraction test passed');
  
  // Test multiplication
  assert(calculator.multiply(2, 3) == 6, 'Multiplication test failed');
  print('✓ Multiplication test passed');
  
  // Test division
  assert(calculator.divide(6, 3) == 2, 'Division test failed');
  print('✓ Division test passed');
  
  // Test power
  assert(calculator.power(2, 3) == 8, 'Power test failed');
  print('✓ Power test passed');
  
  // Test division by zero exception
  bool exceptionCaught = false;
  try {
    calculator.divide(5, 0);
  } catch (e) {
    exceptionCaught = true;
    assert(e is ArgumentError, 'Wrong exception type');
  }
  assert(exceptionCaught, 'Division by zero did not throw exception');
  print('✓ Division by zero exception test passed');
  
  print('All tests passed!');
}

/* 
With the test package, you would write tests like this:

import 'package:test/test.dart';
import '../lib/calculator.dart';

void main() {
  group('Calculator', () {
    late Calculator calculator;
    
    setUp(() {
      calculator = Calculator();
    });
    
    test('addition', () {
      expect(calculator.add(2, 3), equals(5));
    });
    
    test('subtraction', () {
      expect(calculator.subtract(5, 3), equals(2));
    });
    
    test('multiplication', () {
      expect(calculator.multiply(2, 3), equals(6));
    });
    
    test('division', () {
      expect(calculator.divide(6, 3), equals(2));
    });
    
    test('power', () {
      expect(calculator.power(2, 3), equals(8));
    });
    
    test('division by zero throws ArgumentError', () {
      expect(() => calculator.divide(5, 0), throwsA(isA<ArgumentError>()));
    });
  });
}
*/