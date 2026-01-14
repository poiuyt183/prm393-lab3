import 'dart:convert';

class User {
  final String name;
  final String email;

  User({required this.name, required this.email});

  // Factory to create User from Map
  factory User.fromJson(Map<String, dynamic> json) {
    return User(name: json['name'], email: json['email']);
  }

  @override
  String toString() => 'User: $name ($email)';
}

Future<List<User>> fetchUsers() async {
  // Simulated JSON response from an API
  String jsonResponse = '[{"name": "Poiuyt", "email": "poiuyt@test.com"}, {"name": "KhuyenTV", "email": "khuyentvhe187268@test.com"}]';
  
  List<dynamic> decodedList = jsonDecode(jsonResponse);
  return decodedList.map((item) => User.fromJson(item)).toList();
}

void main() async {
  print('Fetching users...');
  var users = await fetchUsers();
  users.forEach(print);
}
