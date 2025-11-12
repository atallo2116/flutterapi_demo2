class Logger {
  static void info(String message) {
    // ignore: avoid_print
    print('INFO: $message');
  }

  static void error(String message) {
    // ignore: avoid_print
    print('ERROR: $message');
  }
}
