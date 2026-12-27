import 'package:keyo/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class MyTextField extends StatelessWidget {
  const MyTextField({
    required this.hintText,
    this.controller,
    this.inputIcon,
    this.isObscure = false,
    this.validationMessage = 'Please enter a value',
    super.key,
  });

  final String hintText;
  final TextEditingController? controller;
  final bool isObscure;
  final Icon? inputIcon;
  final String validationMessage;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: isObscure,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return validationMessage;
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
