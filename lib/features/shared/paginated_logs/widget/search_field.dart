import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';

class LogsSearchFieldSliver extends StatelessWidget {
  const LogsSearchFieldSliver({
    super.key,
    required this.controller,
    required this.loading,
    required this.onChanged,
    required this.onSubmitted,
    required this.onSearchPressed,
    this.hintText = 'Search',
  });

  final TextEditingController controller;
  final bool loading;

  final String hintText;

  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSubmitted;

  final VoidCallback onSearchPressed;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        onSubmitted: onSubmitted,

        decoration: InputDecoration(
          hintText: hintText,

          suffixIcon: loading
              ? const Padding(
                  padding: EdgeInsets.all(12),
                  child: SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                )
              : IconButton(
                  onPressed: onSearchPressed,
                  icon: const Icon(AppIcons.search),
                ),
        ),
      ),
    );
  }
}
