import 'package:flutter/material.dart';

class SigninInputField extends StatefulWidget {
  const SigninInputField({
    super.key,
    required this.controller,
    required this.obscureText,
    required this.hintText,
    required this.prefixIcon,
    this.enableVisibilityToggle = false,
  });

  final TextEditingController? controller;
  final bool obscureText;
  final String hintText;
  final Widget? prefixIcon;
  final bool enableVisibilityToggle;

  @override
  State<SigninInputField> createState() => _SigninInputFieldState();
}

class _SigninInputFieldState extends State<SigninInputField> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        border: BoxBorder.all(
          width: 1,
          color: Color(0xffC1C6D6),
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: widget.controller,
        obscureText: _obscureText,
        textAlignVertical: TextAlignVertical.center,
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          border: InputBorder.none,
          hintText: widget.hintText,
          prefixIcon: widget.prefixIcon,
          suffixIcon: widget.enableVisibilityToggle
              ? IconButton(
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                  icon: Icon(
                    _obscureText ? Icons.visibility_off : Icons.visibility,
                  ),
                )
              : null,
        ),
      ),
    );
  }
}
