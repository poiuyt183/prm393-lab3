class Settings {
  static Settings? _instance;

  // Private named constructor
  Settings._internal();

  // Factory constructor checks if an instance already exists
  factory Settings() {
    _instance ??= Settings._internal();
    return _instance!;
  }

  String appTheme = 'Dark';
}

void main() {
  var s1 = Settings();
  var s2 = Settings();

  print('Are s1 and s2 the same instance? ${identical(s1, s2)}'); // true

  s1.appTheme = 'Light';
  print(
    's2 theme: ${s2.appTheme}',
  ); // Also 'Light' because it's the same object
}
