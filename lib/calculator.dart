/// A simple calculator library to demonstrate Dart library structure.

/// Calculator class that provides basic arithmetic operations.
class Calculator {
  /// Adds two numbers and returns the result.
  double add(double a, double b) {
    return a + b;
  }

  /// Subtracts the second number from the first and returns the result.
  double subtract(double a, double b) {
    return a - b;
  }

  /// Multiplies two numbers and returns the result.
  double multiply(double a, double b) {
    return a * b;
  }

  /// Divides the first number by the second and returns the result.
  /// 
  /// Throws an [ArgumentError] if [b] is zero.
  double divide(double a, double b) {
    if (b == 0) {
      throw ArgumentError('Cannot divide by zero');
    }
    return a / b;
  }

  /// Calculates the power of [a] raised to [b].
  double power(double a, double b) {
    return _powerHelper(a, b.toInt());
  }

  /// Helper method for power calculation.
  double _powerHelper(double base, int exponent) {
    if (exponent == 0) {
      return 1;
    }
    
    if (exponent < 0) {
      return 1 / _powerHelper(base, -exponent);
    }
    
    if (exponent % 2 == 0) {
      final half = _powerHelper(base, exponent ~/ 2);
      return half * half;
    } else {
      return base * _powerHelper(base, exponent - 1);
    }
  }
}