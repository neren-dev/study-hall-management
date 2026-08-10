import 'package:flutter/material.dart';

double measureTextHeight({
  required BuildContext context,
  required String text,
  required TextStyle? style,
  int maxLines = 2,
  String? ellipsis,
}) {
  final painter = TextPainter(
    text: TextSpan(text: text, style: style),
    textScaler: MediaQuery.of(context).textScaler,
    textDirection: Directionality.of(context),
    maxLines: maxLines,

    ellipsis: ellipsis ?? '…',
  )..layout();

  return painter.height;
}
