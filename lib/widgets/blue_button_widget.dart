import 'package:material_ui/material_ui.dart';

class BlueButton extends StatelessWidget {
  const BlueButton({
    required this.lable,
    this.onPressed,
    super.key,
  });

  final String lable;
  final VoidCallback? onPressed;

  static const Color _buttonColor = Color(0xFF68A4EC);
  static const Color _textColor = Color(0xFF101C2D);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: _buttonColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: onPressed ?? () {},
        child: Text(
          lable,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: _textColor,
          ),
        ),
      ),
    );
  }
}
