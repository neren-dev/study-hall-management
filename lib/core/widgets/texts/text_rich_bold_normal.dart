import 'package:flutter/material.dart';

class TextRichBoldNormal extends StatelessWidget {
  const TextRichBoldNormal({
    super.key,
    required this.boldText,
    this.textColor,
    this.normalText,
    this.maxLines,
    this.textAlign,
  });

  final String boldText;
  final String? normalText;
  final Color? textColor;
  final int? maxLines;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      TextSpan(
        style: TextStyle(color: textColor),
        children: [
          TextSpan(
            text: boldText,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          if (normalText != null) TextSpan(text: normalText),
        ],
      ),
    );
  }
}
