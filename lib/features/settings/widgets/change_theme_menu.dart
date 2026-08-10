import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/core/widgets/miscellaneous/loading_widget.dart';
import 'package:study_hall_management/features/settings/widgets/group_title.dart';
import 'package:study_hall_management/features/shared/logic/state/preferences/theme_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChangeThemeMenu extends ConsumerWidget {
  const ChangeThemeMenu({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final asyncThemeMode = ref.watch(uiThemeAsyncProvider);

    final menuFieldColor = getItemColor(asyncThemeMode.value);

    Widget menuBody(ThemeMode themeMode) => DropdownMenu<ThemeMode>(
      enableSearch: false,
      selectOnly: true,

      textStyle: TextStyle(color: menuFieldColor),

      inputDecorationTheme: Theme.of(context).inputDecorationTheme.copyWith(
        filled: true,
        fillColor: menuFieldColor?.withAlpha(30),
        prefixIconColor: menuFieldColor,
      ),

      // label: const Text("Current App Theme"),
      onSelected: (value) {
        if (value != null) {
          /// Persists and updates app theme via notifier (triggers rebuild across app).
          ref.read(uiThemeAsyncProvider.notifier).switchThemeMode(value);
        }
      },

      /// Keeps dropdown in sync with current persisted theme.
      initialSelection: themeMode,
      leadingIcon: themeModeLeadingIcon(themeMode),
      dropdownMenuEntries: ThemeMode.values.map<DropdownMenuEntry<ThemeMode>>((
        mode,
      ) {
        final itemColor = getItemColor(mode);
        return DropdownMenuEntry(
          value: mode,
          label: switch (mode) {
            ThemeMode.system => "System",
            ThemeMode.dark => "Dark",
            ThemeMode.light => "Light",
          },
          style: MenuItemButton.styleFrom(foregroundColor: itemColor),
          leadingIcon: themeModeLeadingIcon(mode),
        );
      }).toList(),
    );

    return asyncThemeMode.when(
      data: (themeMode) {
        return Card(
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              const SettingsGroupTitle(text: 'Apprearance'),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  shape: commonTileBorder(context),
                  title: Wrap(
                    alignment: .spaceBetween,
                    crossAxisAlignment: .center,
                    runSpacing: 10,
                    spacing: 10,
                    children: [
                      Text(
                        'App Theme',
                        style: Theme.of(context).listTileTheme.titleTextStyle,
                      ),
                      menuBody(themeMode),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
      loading: () {
        return const LoadingWidget();
      },
      error: (e, _) {
        return Center(child: Text(e.toString()));
      },
    );
  }

  Color? getItemColor(ThemeMode? mode) {
    return switch (mode) {
      null => null,
      ThemeMode.system => null,
      ThemeMode.light => Colors.amber.shade800,
      ThemeMode.dark => Colors.blue,
    };
  }

  Icon themeModeLeadingIcon(ThemeMode mode) {
    final color = getItemColor(mode);
    return switch (mode) {
      ThemeMode.system => Icon(AppIcons.mobile, color: color),
      ThemeMode.dark => Icon(AppIcons.moonStars, color: color),
      ThemeMode.light => Icon(AppIcons.sunny, color: color),
    };
  }
}

/*
 Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  minTileHeight: dropDownMenuHeight,
                  shape: commonTileBorder(context),
                  title: Text(
                    'App Theme',
                    // style: Theme.of(context).listTileTheme.titleTextStyle,
                  ),
                  trailing: menuBody(themeMode),
                ),
              ),
*/
