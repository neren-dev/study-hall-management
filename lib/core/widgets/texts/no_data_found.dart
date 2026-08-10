import 'package:flutter/material.dart';

class NoDataFoundText extends StatelessWidget {
  const NoDataFoundText({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              wordSpacing: 1.5,
              letterSpacing: 1.5,
            ),
          ),
        ),
      ),
    );
  }
}
