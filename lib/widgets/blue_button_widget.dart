import 'package:material_ui/material_ui.dart';

class BlueButton extends StatelessWidget {
  const BlueButton({
    required this.lable,
    this.onPressed,
    super.key,
  });

  final String lable;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed ?? () {},
      child: Text(lable),
    );
  }
}
