import 'package:flutter/services.dart' show FilteringTextInputFormatter;

abstract class InputFormatter {
  static final email = [
    FilteringTextInputFormatter.allow(RegExp(r'[a-z@.\+0-9_]')),
    FilteringTextInputFormatter.deny(RegExp(r'\+@')),
    FilteringTextInputFormatter.deny(RegExp('[+_]{2,}')),
  ];

  static final password = [FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9!@#\$%\^&\*\(\)\-_=+\[\]\{\}\\|;:,<\.>\/\?~`]'))];
}
