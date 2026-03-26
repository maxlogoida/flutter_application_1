import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String labelText;
  final bool isObscure;

  const CustomTextField({
    super.key,
    required this.labelText,
    this.isObscure = false, 
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: isObscure,
      style: const TextStyle(
        color: Color(0xFF272727),
        fontSize: 14,
        fontWeight: FontWeight.w400,
        fontFamily: 'Montserrat',
      ),
      decoration: InputDecoration(
        labelText: labelText,
        labelStyle: const TextStyle(
          color: Color(0x7F272727),
          fontSize: 14,
          fontWeight: FontWeight.w400,
          fontFamily: 'Montserrat',
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(width: 1, color: Color(0x7F272727)),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(width: 1.5, color: Color(0xFFF79E89)),
          borderRadius: BorderRadius.circular(12),
        ),
        suffixIcon: isObscure 
          ? const Icon(Icons.visibility_off_outlined, color: Color(0x7F272727)) 
          : null,
      ),
    );
  }
}