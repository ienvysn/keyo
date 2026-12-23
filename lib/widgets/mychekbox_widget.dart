import 'package:material_ui/material_ui.dart';

class MyCheckbox extends StatelessWidget {
  const MyCheckbox({
    super.key,
    required this.rememberMe,
    required this.onChanged,
  });

  final bool rememberMe;
  final ValueChanged<bool> onChanged;

  static const Color _activeColor = Color(0xFF68A4EC);

  @override
  Widget build(BuildContext context) {
    return Checkbox(
      value: rememberMe,
      visualDensity: const VisualDensity(
        horizontal: -1,
        vertical: -4,
      ),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      activeColor: _activeColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(5),
      ),
      onChanged: (bool? value) {
        onChanged(value ?? false);
      },
    );
  }
}
