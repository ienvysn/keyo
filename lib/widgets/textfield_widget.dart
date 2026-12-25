import 'package:keyo/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class MyTextField extends StatelessWidget {
  const MyTextField({
    required this.hintText,
    this.inputIcon,
    this.isObscure = false,
    super.key,
  });

  final String hintText;
  final bool isObscure;
  final Icon? inputIcon;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: isObscure,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter your email';
        }
        return null;
      },
      style: const TextStyle(
        fontFamily: 'Inter',
        fontWeight: FontWeight.w400,
        color: AppColors.textPrimary,
      ),
      decoration: InputDecoration(
        suffixIcon: inputIcon,
        hintText: hintText,
      ),
    );
  }
}
