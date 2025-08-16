// async_example.dart - Demonstrates asynchronous programming in Dart

import 'dart:async'; // Import for StreamController and other async utilities

void main() async {
  print('Starting async examples...');
  
  // Basic Future example
  print('\n--- Basic Future ---');
  print('Before Future');
  await basicFuture();
  print('After Future');
  
  // Multiple Futures with Future.wait
  print('\n--- Multiple Futures ---');
  await multipleFutures();
  
  // Using Future.then() instead of await
  print('\n--- Future.then() ---');
  usingThen();
  
  // Give time for the then() example to complete
  await Future.delayed(Duration(seconds: 2));
  
  // Error handling with try-catch
  print('\n--- Error Handling ---');
  await errorHandling();
  
  // Streams example
  print('\n--- Streams ---');
  await streamsExample();
  
  print('\nAll async examples completed!');
}

// Basic Future example
Future<void> basicFuture() async {
  print('Inside basicFuture - before delay');
  // Simulate a network request or file I/O
  await Future.delayed(Duration(seconds: 1), () {
    print('Future completed after 1 second');
  });
  print('Inside basicFuture - after delay');
}

// Multiple Futures with Future.wait
Future<void> multipleFutures() async {
  print('Starting multiple futures');
  
  // Create several futures that complete after different delays
  final future1 = Future.delayed(
    Duration(milliseconds: 500),
    () => 'Future 1 result',
  );
  
  final future2 = Future.delayed(
    Duration(milliseconds: 300),
    () => 'Future 2 result',
  );
  
  final future3 = Future.delayed(
    Duration(milliseconds: 800),
    () => 'Future 3 result',
  );
  
  // Wait for all futures to complete
  final results = await Future.wait([future1, future2, future3]);
  
  // Print results
  print('All futures completed with results:');
  for (var i = 0; i < results.length; i++) {
    print('  Result ${i + 1}: ${results[i]}');
  }
}

// Using Future.then() instead of await
void usingThen() {
  print('Starting Future.then() example');
  
  Future.delayed(Duration(milliseconds: 500), () => 'Future result')
    .then((result) {
      print('Future completed with result: $result');
      return 'Modified $result'; // Return a new value for the next then
    })
    .then((modifiedResult) {
      print('Chain result: $modifiedResult');
    })
    .catchError((error) {
      print('Error occurred: $error');
    })
    .whenComplete(() {
      print('Future chain completed');
    });
  
  print('Future.then() example initiated (non-blocking)');
}

// Error handling with try-catch
Future<void> errorHandling() async {
  // Using try-catch with async/await
  try {
    print('Attempting operation that might fail');
    await Future.delayed(Duration(milliseconds: 300), () {
      throw Exception('Simulated error');
    });
    print('This line will not execute if there is an error');
  } catch (e) {
    print('Caught error: $e');
  } finally {
    print('Finally block always executes');
  }
}

// Streams example
Future<void> streamsExample() async {
  print('Creating a stream of numbers');
  
  // Create a stream that emits numbers every 200ms
  final controller = StreamController<int>();
  final stream = controller.stream;
  
  // Listen to the stream
  final subscription = stream.listen(
    (data) => print('Received from stream: $data'),
    onError: (error) => print('Stream error: $error'),
    onDone: () => print('Stream closed'),
  );
  
  // Add data to the stream
  for (var i = 1; i <= 5; i++) {
    controller.add(i);
    await Future.delayed(Duration(milliseconds: 200));
  }
  
  // Simulate an error
  controller.addError('Simulated stream error');
  await Future.delayed(Duration(milliseconds: 200));
  
  // Add more data
  controller.add(42);
  await Future.delayed(Duration(milliseconds: 200));
  
  // Close the stream when done
  await controller.close();
  
  // Cancel the subscription (not necessary here since we closed the stream)
  // subscription.cancel();
}