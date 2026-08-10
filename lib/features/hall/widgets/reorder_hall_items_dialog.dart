import 'package:flutter/material.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/core/widgets/buttons/async_loading_button.dart';
import 'package:study_hall_management/core/widgets/dialogs/common_dialog.dart';
import 'package:study_hall_management/core/widgets/overlays/show_app_snackbar.dart';
import 'package:study_hall_management/features/hall/widgets/hall_item_name_dialog.dart';
import 'package:study_hall_management/features/settings/widgets/group_title.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';

class ReorderHallItemsDialog<T> extends StatefulWidget {
  const ReorderHallItemsDialog({
    super.key,
    required this.title,
    required this.items,
    required this.getId,
    required this.getName,
    required this.onSave,
  });

  final String title;
  final List<T> items;

  final Object Function(T item) getId;
  final String Function(T item) getName;

  final Future<void> Function(List<T> items) onSave;

  @override
  State<ReorderHallItemsDialog<T>> createState() =>
      _ReorderHallItemsDialogState<T>();
}

class _ReorderHallItemsDialogState<T> extends State<ReorderHallItemsDialog<T>> {
  late List<T> reorderedItems;

  bool isSaving = false;

  @override
  void initState() {
    super.initState();
    reorderedItems = [...widget.items];
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !isSaving,
      child: AppCommonDialog(
        children: [
          AppDialogTitle(title: widget.title, canClose: !isSaving),

          AsyncScaleButton.outlined(
            isDisabled: isSaving,
            isActive: isSaving,
            label: 'Save',
            onPressed: () async {
              try {
                isSaving = true;
                setState(() {});

                await widget.onSave(reorderedItems);

                if (context.mounted) {
                  Navigator.pop(context);
                }
              } catch (e, st) {
                logger.log('$e\n$st');

                if (context.mounted) {
                  showErrorSnackbar();
                }
              } finally {
                isSaving = false;

                if (context.mounted) {
                  setState(() {});
                }
              }
            },
          ),

          ReorderableListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            primary: false,
            buildDefaultDragHandles: false,
            itemCount: reorderedItems.length,
            itemBuilder: (context, index) {
              final item = reorderedItems[index];

              return Padding(
                key: ValueKey(widget.getId(item)),
                padding: const EdgeInsets.fromLTRB(8, 4, 42, 4),
                child: ReorderableDragStartListener(
                  index: index,
                  child: Card(
                    shape: commonTileBorder(context),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(child: Text(widget.getName(item))),
                          const Icon(AppIcons.dragHandle),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
            onReorderItem: (oldIndex, newIndex) {
              if (oldIndex == newIndex) return;

              final item = reorderedItems.removeAt(oldIndex);
              reorderedItems.insert(newIndex, item);

              setState(() {});
            },
          ),
        ],
      ),
    );
  }
}

class ReorderHallItemsMenuButton<T> extends StatelessWidget {
  const ReorderHallItemsMenuButton({
    super.key,
    required this.itemType,
    required this.items,
    required this.getId,
    required this.getName,
    required this.onSave,
    required this.parentContext,
  });

  final BuildContext parentContext;

  final HallItemType itemType;
  final List<T> items;

  final Object Function(T item) getId;
  final String Function(T item) getName;

  final Future<void> Function(List<T> items) onSave;

  @override
  Widget build(BuildContext context) {
    const color = Color.fromARGB(255, 255, 160, 0);
    return MenuItemButton(
      onPressed: () {
        showDialog(
          context: parentContext,
          barrierDismissible: false,
          builder: (context) => ReorderHallItemsDialog(
            title: 'Reorder ${itemType.getTitle}s',
            items: items,
            getId: getId,
            getName: getName,
            onSave: onSave,
          ),
        );
      },

      leadingIcon: const Icon(AppIcons.reorder, color: color),

      style: MenuItemButton.styleFrom(foregroundColor: Colors.amber),

      child: Text(
        'Reorder ${itemType.getTitle}s',
        style: const TextStyle(color: Color.fromARGB(255, 255, 160, 0)),
      ),
    );
  }
}
