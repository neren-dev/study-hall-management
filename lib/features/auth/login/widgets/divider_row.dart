import 'package:study_hall_management/features/auth/login/widgets/theme.dart';
import 'package:flutter/material.dart';

class DividerRow extends StatelessWidget {
  const DividerRow({super.key});

  @override
  Widget build(BuildContext context) {
    return LoginTheme.dividerRowTheme(
      context,
      const Row(
        // ⚠️ Layout rule:
        // Expanded requires its parent (Row) to have bounded/max width.
        // If the parent tries to shrink (e.g., mainAxisSize: MainAxisSize.min),
        // it conflicts with Expanded → can cause the row to collapse or not render.
        //
        // So: NEVER combine Expanded with a shrink-wrapping Row.
        spacing: 8,
        children: [
          Expanded(child: Divider(color: LoginTheme.dividerColor)),
          Text("Or", style: TextStyle(color: LoginTheme.dividerColor)),
          Expanded(child: Divider(color: LoginTheme.dividerColor)),
        ],
      ),
    );
  }
}
