abstract class Environment {
  static const String local = 'local';
  static const String remote = 'remote';
}

class DIConfig {
  static String _currentEnvironment = Environment.local;

  static String get environment => _currentEnvironment;

  static bool get isLocal => _currentEnvironment == Environment.local;
  static bool get isRemote => _currentEnvironment == Environment.remote;

  static void setEnvironment(String environment) {
    _currentEnvironment = environment;
  }

  static void useLocal() {
    _currentEnvironment = Environment.local;
  }

  static void useRemote({String? baseUrl}) {
    _currentEnvironment = Environment.remote;
  }
}
