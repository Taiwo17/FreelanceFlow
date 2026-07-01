import 'package:flutter/material.dart';

class InputField extends StatelessWidget {
  const InputField({
    super.key,
    required this.controller,
    required this.obscureText,
    required this.prefixIcon,
    required this.hintText,
  });

  final TextEditingController? controller;
  final bool obscureText;
  final Widget? prefixIcon;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        prefixIcon: prefixIcon,
        hintText: hintText,
        filled: true,
        fillColor: Color(0xffFFFFFF),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: Color(0xffC1C6D6),
            style: BorderStyle.solid,
            width: 1,
          ),
        ),
      ),
    );
  }
}
