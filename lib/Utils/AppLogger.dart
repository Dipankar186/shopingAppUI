import 'package:logger/logger.dart';

class AppLogger {
  final logger = Logger(printer: PrettyPrinter(methodCount: 0, colors: true));
}
