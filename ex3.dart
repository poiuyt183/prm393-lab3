import 'dart:async';

void main() {
  print('1. Main Start');

  // Event Queue: High latency, for I/O and Timers
  Future(() => print('4. Future (Event Queue)'));

  // Microtask Queue: For very short internal actions
  scheduleMicrotask(() {
    print('3. Microtask (Internal Queue)');
  });

  print('2. Main End');
}

/* EXPLANATION:
Dart executes the main synchronous code first. 
Then, it clears the Microtask Queue entirely before 
checking the Event Queue. This is why 3 prints before 4.
*/
