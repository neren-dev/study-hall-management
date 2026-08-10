import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:study_hall_management/features/shared/logic/utils/clipboard_copy.dart';

class ProfileItemCard extends StatefulWidget {
  final String headerText;

  /// If given text is an empty string or null,
  /// then text will automatically default to 'No Data'
  final String? text;
  final VoidCallback? onEdit;
  const ProfileItemCard({
    super.key,
    required this.headerText,
    required this.text,
    this.onEdit,
  });

  static const TextStyle itemCardTitle = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 16,
  );

  @override
  State<ProfileItemCard> createState() => _ProfileItemCardState();
}

class _ProfileItemCardState extends State<ProfileItemCard> {
  final MenuController _menuController = MenuController();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: widget.text?.isEmpty != false
          ? null
          : _menuController.isOpen
          ? _menuController.close
          : _menuController.open,
      child: MenuAnchor(
        controller: _menuController,

        menuChildren: [
          MenuItemButton(
            onPressed: () {
              ClipboardCopy.copy(widget.text!);
            },
            leadingIcon: const Icon(AppIcons.copy, fill: 0),
            child: const Text('Copy'),
          ),
          if (widget.onEdit != null)
            MenuItemButton(
              onPressed: widget.onEdit,
              leadingIcon: const Icon(AppIcons.editPerson, fill: 0),
              child: const Text('Edit'),
            ),
        ],
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 12),
            child: Column(
              spacing: 2,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    widget.headerText,
                    style: ProfileItemCard.itemCardTitle,
                  ),
                ),
                CustomInputDecorator(text: widget.text),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CustomInputDecorator extends StatelessWidget {
  final String? text;
  const CustomInputDecorator({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return InputDecorator(
      // expands: true,
      // not required, the field itself expands in height on extra text
      decoration: const InputDecoration(border: OutlineInputBorder()),
      child: text?.isEmpty == false ? Text(text!) : const Text('No Data'),
    );
  }
}
