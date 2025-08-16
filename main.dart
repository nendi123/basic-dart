// main.dart - Entry point for Dart applications

void main() {
  // Print to console
  print('Hello, Dart World!');
  
  // Variables and data types
  variablesExample();
  
  // Control flow
  controlFlowExample();
  
  // Functions
  functionsExample();
  
  // Collections
  collectionsExample();
  
  // Classes and objects
  classesExample();
}

// Variables and data types
void variablesExample() {
  print('\n--- Variables and Data Types ---');
  
  // String
  String name = 'Dart';
  print('String: $name');
  
  // Numbers (int and double)
  int age = 10; // Dart was released in 2011
  double pi = 3.14159;
  print('Integer: $age');
  print('Double: $pi');
  
  // Boolean
  bool isDartFun = true;
  print('Boolean: $isDartFun');
  
  // Dynamic type
  dynamic dynamicVar = 'This can be any type';
  print('Dynamic initially: $dynamicVar');
  dynamicVar = 42;
  print('Dynamic changed: $dynamicVar');
  
  // Constants
  const String language = 'Dart';
  final DateTime now = DateTime.now();
  print('Const: $language');
  print('Final: $now');
}

// Control flow
void controlFlowExample() {
  print('\n--- Control Flow ---');
  
  // If-else statement
  int number = 42;
  if (number > 50) {
    print('Number is greater than 50');
  } else if (number == 42) {
    print('Number is the answer to everything!');
  } else {
    print('Number is less than or equal to 50');
  }
  
  // For loop
  print('\nFor loop:');
  for (int i = 1; i <= 3; i++) {
    print('Count: $i');
  }
  
  // While loop
  print('\nWhile loop:');
  int count = 1;
  while (count <= 3) {
    print('Count: $count');
    count++;
  }
  
  // Switch statement
  print('\nSwitch statement:');
  String fruit = 'apple';
  switch (fruit) {
    case 'apple':
      print('Selected fruit is apple');
      break;
    case 'banana':
      print('Selected fruit is banana');
      break;
    default:
      print('Unknown fruit');
  }
}

// Functions
void functionsExample() {
  print('\n--- Functions ---');
  
  // Basic function
  print('Sum: ${add(5, 3)}');
  
  // Function with named parameters
  print('Person: ${describePerson(name: 'Alice', age: 30)}');
  
  // Function with optional parameters
  print('Greeting: ${greet('Bob')}');
  print('Greeting with title: ${greet('Charlie', title: 'Dr.')}');
  
  // Anonymous function (lambda/closure)
  var numbers = [1, 2, 3, 4, 5];
  numbers.forEach((number) {
    print('Number squared: ${number * number}');
  });
}

// Basic function with return type
int add(int a, int b) {
  return a + b;
}

// Function with named parameters
String describePerson({required String name, required int age}) {
  return '$name is $age years old';
}

// Function with optional parameters
String greet(String name, {String title = ''}) {
  return 'Hello, ${title.isNotEmpty ? "$title " : ""}$name!';
}

// Collections
void collectionsExample() {
  print('\n--- Collections ---');
  
  // Lists
  print('\nLists:');
  List<String> fruits = ['apple', 'banana', 'orange'];
  print('Fruits: $fruits');
  print('First fruit: ${fruits[0]}');
  fruits.add('grape');
  print('After adding grape: $fruits');
  
  // Sets
  print('\nSets:');
  Set<int> numbers = {1, 2, 3, 3, 4}; // Note: duplicates are automatically removed
  print('Numbers set: $numbers');
  numbers.add(5);
  print('After adding 5: $numbers');
  
  // Maps
  print('\nMaps:');
  Map<String, dynamic> person = {
    'name': 'John',
    'age': 30,
    'isStudent': false
  };
  print('Person: $person');
  print('Name: ${person['name']}');
  person['city'] = 'New York';
  print('After adding city: $person');
}

// Classes and objects
void classesExample() {
  print('\n--- Classes and Objects ---');
  
  // Create an instance of Person
  var person = Person('Alice', 30);
  print(person.introduce());
  
  // Create an instance of Student (subclass)
  var student = Student('Bob', 20, 'Computer Science');
  print(student.introduce());
  
  // Using getters and setters
  print('\nGetter/Setter example:');
  var rectangle = Rectangle(width: 5, height: 10);
  print('Area: ${rectangle.area}');
  rectangle.width = 7;
  print('New area after changing width: ${rectangle.area}');
}

// Basic class
class Person {
  String name;
  int age;
  
  // Constructor
  Person(this.name, this.age);
  
  // Method
  String introduce() {
    return 'Hi, I\'m $name and I\'m $age years old.';
  }
}

// Inheritance
class Student extends Person {
  String major;
  
  // Constructor with super call
  Student(String name, int age, this.major) : super(name, age);
  
  // Method override
  @override
  String introduce() {
    return '${super.introduce()} I study $major.';
  }
}

// Class with getters and setters
class Rectangle {
  double _width;
  double _height;
  
  // Constructor with named parameters
  Rectangle({required double width, required double height})
      : _width = width,
        _height = height;
  
  // Getters
  double get width => _width;
  double get height => _height;
  double get area => _width * _height;
  
  // Setters
  set width(double value) {
    if (value > 0) {
      _width = value;
    }
  }
  
  set height(double value) {
    if (value > 0) {
      _height = value;
    }
  }
}