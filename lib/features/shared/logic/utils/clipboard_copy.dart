import 'package:flutter/services.dart';

class ClipboardCopy {
  static void copy(String text) {
    Clipboard.setData(ClipboardData(text: text));
  }
}
