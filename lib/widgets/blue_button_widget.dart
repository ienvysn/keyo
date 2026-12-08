import 'package:material_ui/material_ui.dart';

class BlueButton extends StatelessWidget {
  const new({
    required this.lable,
    this.onPressed,
    super.key,
  });
  final String lable;
  final VoidCallback? onPressed;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: .infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF68A4EC),
          foregroundColor: Color(0xFF101C2D),
          shape: RoundedRectangleBorder(
            borderRadius: .circular(12),
          ),
        ),
        onPressed: onPressed ?? () {},
        child: Text(
          lable,
          style: TextStyle(
            fontSize: 18,
            fontWeight: .w800,
            color: Color(0xFF101C2D),
          ),
        ),
      ),
    );
  }
}
