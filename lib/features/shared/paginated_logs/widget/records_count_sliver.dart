import 'package:flutter/material.dart';

class RecordsCountSliver extends StatelessWidget {
  const RecordsCountSliver({super.key, required this.count});
  final int count;
  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text('$count records'),
      ),
    );
  }
}
