class IdGenerator {
  static String generate() => DateTime.now().millisecondsSinceEpoch.toString();
}
