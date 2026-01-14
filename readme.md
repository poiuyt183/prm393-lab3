Lab 3 – Advanced Dart Practice Exercises

## 1. Objective
Help students master advanced Dart features (asynchronous programming, streams, microtasks, JSON handling, and factory constructors) through five runnable exercises that work in DartPad or in IDEs such as Android Studio / VS Code.

## 2. Requirements
Complete five focused mini-projects:

1. **Product Model & Repository** – Design a `Product` class and a `ProductRepository` API that exposes both `Future` (for bulk reads) and `Stream` (for live additions) behaviors, powered by a `StreamController.broadcast()` so terminal output shows newly pushed products.
2. **User Repository with JSON** – Model a `User` with JSON (via `User.fromJson(Map<String, dynamic>)`) and simulate fetching/parsing a JSON API payload, returning the result through `Future<List<User>>` and printing the users.
3. **Async + Microtask Debugging** – Highlight execution ordering by combining `scheduleMicrotask()` and `Future(() { ... })` callbacks and printing their interleaving, explaining why microtasks run before event callbacks.
4. **Stream Transformation** – Emit numbers `1` through `5`, apply `map()` to square them, then `where()` to keep even results, and print each value as it arrives.
5. **Factory Constructors & Cache** – Use a private constructor plus a `factory Settings()` that returns a cached singleton instance and confirm two references are identical via `identical(a, b)`.

All examples must run without errors, include concise inline comments describing intent, and log key outcomes to the console.

## 3. Guided Steps

### Exercise 1 – Product Model & Repository
- Implement a `Product` class with `id`, `name`, and `price`.
- Build `ProductRepository` exposing `Future<List<Product>> getAll()` and `Stream<Product> liveAdded()` backed by a `StreamController.broadcast()` so multiple listeners can watch new items.
- Emit a few products, await the future list, and print both the list and stream events.

### Exercise 2 – User Repository with JSON
- Define `User` plus `User.fromJson(Map<String, dynamic>)`.
- Simulate an API response (JSON array) and parse it inside a `Future<List<User>>`.
- Print names/emails to verify deserialization.

### Exercise 3 – Async + Microtask Debugging
- Schedule a microtask and a future callback that log when they execute.
- Observe the printed order and add inline commentary explaining why the microtask runs before the scheduled `Future` event-handling callback.

### Exercise 4 – Stream Transformation
- Create a stream of integers `Stream.fromIterable([1, 2, 3, 4, 5])`.
- Chain `map((n) => n * n)` then `where((n) => n.isEven)`.
- Listen, print each emission, and demonstrate the transformed sequence.

### Exercise 5 – Factory Constructors & Cache
- Create `Settings` with a private constructor and a `factory Settings()` that caches and returns a singleton instance.
- Declare two variables assigned via `Settings()` and print `identical(first, second)` to prove the cache works.

## 4. Expected Results
- Each exercise compiles and emits console output showing the resolved futures, stream events, microtask ordering, stream transformations, and a successful singleton check.
- Students should observe the interplay of async constructs, stream operators, and factory-based caching.

## 5. Submission
- Provide a single Dart file (e.g., `lab3.dart`) or zipped project covering all five exercises with console-friendly logging and brief inline comments.
- Evaluation weighs implementation correctness (40%), readability/comments (20%), output fidelity (20%), and async/stream usage (20%).

## 6. Running the Exercises
1. Use `dart run lab3.dart` (or paste into DartPad) to execute all five exercises sequentially.
2. Observe console logs for stream events, microtask ordering, JSON parsing, and singleton verification.
3. Adjust/update the code if any output differs from the expected behavior described above.
