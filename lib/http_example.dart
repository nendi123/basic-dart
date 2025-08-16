// Example of making HTTP requests in Dart
// Note: To run this example, you need to add the http package to your pubspec.yaml:
// dependencies:
//   http: ^0.13.5

// This is for demonstration purposes only

// In a real project, you would import the http package:
// import 'package:http/http.dart' as http;
import 'dart:convert'; // For JSON parsing

void main() async {
  print('HTTP Request Example');
  print('==================');
  
  // This is a mock function that simulates an HTTP request
  // In a real application, you would use the http package
  final response = await mockHttpGet('https://jsonplaceholder.typicode.com/posts/1');
  
  if (response.statusCode == 200) {
    // If the server returns a 200 OK response, parse the JSON
    final data = jsonDecode(response.body);
    print('Successfully fetched data:');
    print('Title: ${data['title']}');
    print('Body: ${data['body']}');
    print('User ID: ${data['userId']}');
    print('Post ID: ${data['id']}');
  } else {
    // If the server did not return a 200 OK response,
    // throw an exception or handle the error
    print('Failed to load data. Status code: ${response.statusCode}');
    print('Error: ${response.body}');
  }
  
  print('\nTo make real HTTP requests, update your pubspec.yaml with:');
  print('''
dependencies:
  http: ^0.13.5
''');
  print('Then use the following code:');
  print('''
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() async {
  final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts/1'));
  
  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    print('Title: \${data[\'title\']}');
  } else {
    print('Failed to load data');
  }
}
''');
}

// Mock HTTP response class
class MockHttpResponse {
  final int statusCode;
  final String body;
  
  MockHttpResponse(this.statusCode, this.body);
}

// Mock HTTP GET request function
Future<MockHttpResponse> mockHttpGet(String url) async {
  // Simulate network delay
  await Future.delayed(Duration(seconds: 1));
  
  // Check if the URL is valid and return mock data
  if (url == 'https://jsonplaceholder.typicode.com/posts/1') {
    // Return a successful response with mock data
    return MockHttpResponse(200, '''
{
  "userId": 1,
  "id": 1,
  "title": "sunt aut facere repellat provident occaecati excepturi optio reprehenderit",
  "body": "quia et suscipit\nsuscipit recusandae consequuntur expedita et cum\nreprehenderit molestiae ut ut quas totam\nnostrum rerum est autem sunt rem eveniet architecto"
}
''');
  } else {
    // Return an error response
    return MockHttpResponse(404, '{"error": "Not found"}');
  }
}