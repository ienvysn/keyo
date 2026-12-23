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

  static const Color _textColor = Color(0xFFDEDEDE);
  static const Color _fillColor = Color(0xFF1B1B1B);
  static const Color _borderColor = Color(0x003A3A3A);
  static const Color _errorColor = Color(0xFFF87171);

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
        color: _textColor,
      ),
      decoration: InputDecoration(
        filled: true,
        suffixIcon: inputIcon,
        fillColor: _fillColor,
        labelStyle: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 12,
          color: _textColor,
        ),
        hintText: hintText,
        hintStyle: const TextStyle(
          fontFamily: 'Inter',
          fontWeight: FontWeight.w400,
          color: _textColor,
          fontSize: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: _borderColor,
            width: 5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: _borderColor,
            width: 10,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: _errorColor,
            width: 1,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: _errorColor,
            width: 1,
          ),
        ),
        errorStyle: const TextStyle(
          fontFamily: 'Inter',
          color: _errorColor,
          backgroundColor: Colors.transparent,
        ),
      ),
    );
  }
}
