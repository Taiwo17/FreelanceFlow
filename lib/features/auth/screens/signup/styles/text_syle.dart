import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class STextStyle {
  STextStyle._();

  static final TextStyle headingText = GoogleFonts.inter(
    textStyle: TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.bold,
      color: Color(0xff191C23),
    ),
  );

  static final TextStyle subtitleText = GoogleFonts.inter(
    textStyle: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.normal,
      color: Color(0xff414754),
    ),
  );

  static final TextStyle labelInputText = GoogleFonts.inter(
    textStyle: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      color: Color(0xff414754),
    ),
  );
  static final TextStyle forgotInputText = GoogleFonts.inter(
    textStyle: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      color: Color(0xff005BBF),
    ),
  );
  static final TextStyle termAndCondtion = GoogleFonts.inter(
    textStyle: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.normal,
      color: Colors.blue,
      decoration: TextDecoration.underline,
    ),
  );

  static final TextStyle continueText = GoogleFonts.inter(
    textStyle: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.normal,
      color: Color(0xff727785),
    ),
  );
  static final TextStyle authTextButton = GoogleFonts.inter(
    textStyle: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w600,
    ),
  );
}
