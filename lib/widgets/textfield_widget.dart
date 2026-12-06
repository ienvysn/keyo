import 'package:material_ui/material_ui.dart';

class MyTextField extends StatelessWidget {
  const new({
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
        color: Color(0xFFDEDEDE),
      ),
      decoration: InputDecoration(
        filled: true,
        suffixIcon: inputIcon,
        fillColor: const Color(0xFF1B1B1B),
        labelStyle: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 12,
          color: Color(0xFFDEDEDE),
        ),
        hintText: hintText,
        hintStyle: const TextStyle(
          fontFamily: 'Inter',
          fontWeight: FontWeight.w400,
          color: Color(0xFFDEDEDE),
          fontSize: 12,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Color(0x003a3a3a),
            width: 5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Color(0x003a3a3a),

            width: 10,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Color(0xFFF87171),
            width: 1,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Color(0xFFF87171),
            width: 1,
          ),
        ),
        errorStyle: const TextStyle(
          fontFamily: 'Inter',
          color: Color(0xFFF87171),
          backgroundColor: Color(0x00000000),
        ),
      ),
    );
  }
}
