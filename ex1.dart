import 'dart:async';

class Product {
  final int id;
  final String name;
  final double price;

  Product(this.id, this.name, this.price);

  @override
  String toString() => 'Product($id, $name, \$$price)';
}

class ProductRepository {
  // Broadcast allows multiple listeners
  final _controller = StreamController<Product>.broadcast();

  // Simulate a database fetch
  Future<List<Product>> getAll() async {
    return [Product(1, 'Laptop', 999.99), Product(2, 'Mouse', 25.0)];
  }

  // Stream for real-time updates
  Stream<Product> liveAdded() => _controller.stream;

  void addProduct(Product p) => _controller.add(p);
}

void main() async {
  var repo = ProductRepository();

  // Listen to the stream first so we don't miss events
  repo.liveAdded().listen((p) => print('LIVE UPDATE: $p'));

  var products = await repo.getAll();
  print('FETCHED: $products');

  Future.delayed(const Duration(seconds: 1), () {
    repo.addProduct(Product(3, 'Keyboard', 45.0));
  });
  
  Future.delayed(const Duration(seconds: 2), () {
    repo.addProduct(Product(4, 'Keyboard', 45.0));
  });
  
  Future.delayed(const Duration(seconds: 3), () {
    repo.addProduct(Product(5, 'GamePad', 45.0));
  });
  
}

