import 'package:flutter/material.dart';
import 'package:freelanceflow/features/auth/screens/signup/styles/text_syle.dart';

class ButtonField extends StatelessWidget {
  const ButtonField({
    super.key,
    required this.text,
    required this.onPressed,
  });

  final String text;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        label: Text(
          text,
          style: STextStyle.authTextButton,
        ),
        icon: Icon(Icons.arrow_forward),
        iconAlignment: IconAlignment.end,
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xff1A73E8),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(8),
          ),
        ),
      ),
    );
  }
}
