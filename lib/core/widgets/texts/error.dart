import 'package:flutter/material.dart';

class CustomErrorWidget extends StatelessWidget {
  final Object error;
  final Object? st;
  const CustomErrorWidget({super.key, required this.error, required this.st});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Text.rich(
          style: const TextStyle(color: Colors.red),
          TextSpan(
            text: '${error.toString()}\n',
            children: st != null ? [TextSpan(text: st.toString())] : null,
          ),
        ),
      ),
    );
  }
}
