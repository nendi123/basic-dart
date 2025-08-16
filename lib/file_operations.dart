// Example of file operations in Dart

import 'dart:io';
import 'dart:convert';

void main() async {
  print('File Operations Example');
  print('======================');
  
  // Define file paths
  final directory = Directory('data');
  final filePath = 'data/sample.txt';
  final jsonFilePath = 'data/user.json';
  
  // Create directory if it doesn't exist
  await createDirectory(directory);
  
  // Write to a text file
  await writeToFile(filePath, 'Hello, Dart File I/O!\nThis is a sample text file.');
  
  // Read from a text file
  await readFromFile(filePath);
  
  // Append to a text file
  await appendToFile(filePath, '\nThis line was appended to the file.');
  
  // Read the updated file
  await readFromFile(filePath);
  
  // Write JSON data to a file
  final user = {
    'id': 1,
    'name': 'John Doe',
    'email': 'john@example.com',
    'isActive': true,
    'roles': ['user', 'admin']
  };
  
  await writeJsonToFile(jsonFilePath, user);
  
  // Read JSON data from a file
  await readJsonFromFile(jsonFilePath);
  
  // List files in a directory
  await listDirectoryContents(directory);
  
  // Delete files (commented out to preserve the files for inspection)
  // await deleteFile(filePath);
  // await deleteFile(jsonFilePath);
  
  print('\nNote: The files have been created in the "data" directory.');
  print('You can inspect them or modify this example to delete them.');
}

// Create a directory if it doesn't exist
Future<void> createDirectory(Directory directory) async {
  try {
    if (!(await directory.exists())) {
      await directory.create();
      print('Directory "${directory.path}" created successfully.');
    } else {
      print('Directory "${directory.path}" already exists.');
    }
  } catch (e) {
    print('Error creating directory: $e');
  }
}

// Write content to a file
Future<void> writeToFile(String filePath, String content) async {
  try {
    final file = File(filePath);
    await file.writeAsString(content);
    print('Successfully wrote to file: $filePath');
  } catch (e) {
    print('Error writing to file: $e');
  }
}

// Read content from a file
Future<void> readFromFile(String filePath) async {
  try {
    final file = File(filePath);
    if (await file.exists()) {
      final contents = await file.readAsString();
      print('\nFile contents of $filePath:');
      print('----------------------------');
      print(contents);
      print('----------------------------');
    } else {
      print('File does not exist: $filePath');
    }
  } catch (e) {
    print('Error reading file: $e');
  }
}

// Append content to a file
Future<void> appendToFile(String filePath, String content) async {
  try {
    final file = File(filePath);
    await file.writeAsString(content, mode: FileMode.append);
    print('Successfully appended to file: $filePath');
  } catch (e) {
    print('Error appending to file: $e');
  }
}

// Write JSON data to a file
Future<void> writeJsonToFile(String filePath, Map<String, dynamic> data) async {
  try {
    final file = File(filePath);
    final jsonString = jsonEncode(data);
    await file.writeAsString(jsonString);
    print('Successfully wrote JSON to file: $filePath');
  } catch (e) {
    print('Error writing JSON to file: $e');
  }
}

// Read JSON data from a file
Future<void> readJsonFromFile(String filePath) async {
  try {
    final file = File(filePath);
    if (await file.exists()) {
      final jsonString = await file.readAsString();
      final data = jsonDecode(jsonString) as Map<String, dynamic>;
      
      print('\nJSON data from $filePath:');
      print('----------------------------');
      print('ID: ${data['id']}');
      print('Name: ${data['name']}');
      print('Email: ${data['email']}');
      print('Active: ${data['isActive']}');
      print('Roles: ${data['roles'].join(', ')}');
      print('----------------------------');
    } else {
      print('File does not exist: $filePath');
    }
  } catch (e) {
    print('Error reading JSON file: $e');
  }
}

// List contents of a directory
Future<void> listDirectoryContents(Directory directory) async {
  try {
    if (await directory.exists()) {
      print('\nContents of directory "${directory.path}":');
      print('----------------------------');
      
      final entities = await directory.list().toList();
      if (entities.isEmpty) {
        print('Directory is empty.');
      } else {
        for (var entity in entities) {
          final type = entity is Directory ? 'Directory' : 'File';
          print('$type: ${entity.path}');
        }
      }
      
      print('----------------------------');
    } else {
      print('Directory does not exist: ${directory.path}');
    }
  } catch (e) {
    print('Error listing directory contents: $e');
  }
}

// Delete a file
Future<void> deleteFile(String filePath) async {
  try {
    final file = File(filePath);
    if (await file.exists()) {
      await file.delete();
      print('Successfully deleted file: $filePath');
    } else {
      print('File does not exist: $filePath');
    }
  } catch (e) {
    print('Error deleting file: $e');
  }
}