import 'package:convertiq/core/utils/theme_mode_mapper.dart';
import 'package:flutter/material.dart';

/// Segmented control for selecting app theme mode.
class ThemeModeSelector extends StatelessWidget {
  const ThemeModeSelector({
    super.key,
    required this.selectedMode,
    required this.onModeSelected,
    this.enabled = true,
  });

  final ThemeMode selectedMode;
  final ValueChanged<ThemeMode> onModeSelected;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const modes = [ThemeMode.system, ThemeMode.light, ThemeMode.dark];

    return SegmentedButton<ThemeMode>(
      segments: modes
          .map(
            (mode) => ButtonSegment<ThemeMode>(
              value: mode,
              label: Text(ThemeModeMapper.label(mode)),
            ),
          )
          .toList(),
      selected: {selectedMode},
      onSelectionChanged: enabled
          ? (selection) => onModeSelected(selection.first)
          : null,
      style: ButtonStyle(
        visualDensity: VisualDensity.compact,
        padding: WidgetStateProperty.all(
          const EdgeInsets.symmetric(horizontal: 8),
        ),
        textStyle: WidgetStateProperty.all(
          theme.textTheme.labelLarge,
        ),
      ),
      showSelectedIcon: false,
    );
  }
}
