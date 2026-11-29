import 'package:material_ui/material_ui.dart';

/// Small segmented toggle with the same API the app used from the
/// toggle_switch package (2.3.0 no longer compiles on current Flutter).
///
/// The parent owns the selected index: it passes it in as
/// [initialLabelIndex] and calls setState from [onToggle].
class ToggleSwitch extends StatelessWidget {
  const ToggleSwitch({
    super.key,
    required this.labels,
    required this.onToggle,
    this.initialLabelIndex = 0,
  });

  final List<String> labels;
  final int? initialLabelIndex;
  final void Function(int? index) onToggle;

  @override
  Widget build(BuildContext context) {
    return ToggleButtons(
      isSelected: [
        for (var i = 0; i < labels.length; i++) i == initialLabelIndex,
      ],
      onPressed: onToggle,
      borderRadius: BorderRadius.circular(8),
      selectedColor: Colors.white,
      fillColor: Colors.teal,
      constraints: const BoxConstraints(minHeight: 48, minWidth: 88),
      children: [
        for (final label in labels)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(label),
          ),
      ],
    );
  }
}
