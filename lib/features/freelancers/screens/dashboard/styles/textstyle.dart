import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';

class FDTextStyle {
  FDTextStyle._();

  static final dayText = GoogleFonts.inter(
    textStyle: TextStyle(
      fontSize: 12,
      color: Color(0xff414754),
      fontWeight: FontWeight.normal,
    ),
  );
  static final nameText = GoogleFonts.inter(
    textStyle: TextStyle(
      fontSize: 18,
      color: Color(0xff005BBF),
      fontWeight: FontWeight.bold,
    ),
  );
  static final totalEarnText = GoogleFonts.inter(
    textStyle: TextStyle(
      fontSize: 16,
      color: Color(0xff414754),
      fontWeight: FontWeight.bold,
      letterSpacing: 0.6,
    ),
  );
  static final totalAmt = GoogleFonts.inter(
    textStyle: TextStyle(
      fontSize: 28,
      color: Color(0xff191C23),
      fontWeight: FontWeight.bold,
      letterSpacing: -0.56,
    ),
  );
  static final percentText = GoogleFonts.inter(
    textStyle: TextStyle(
      fontSize: 14,
      color: Color(0xff9E4300),
      fontWeight: FontWeight.w600,
    ),
  );
  static final monthText = GoogleFonts.inter(
    textStyle: TextStyle(
      fontSize: 14,
      color: Color(0xff414754),
      fontWeight: FontWeight.w600,
    ),
  );
  static final activeProjectText = GoogleFonts.inter(
    textStyle: TextStyle(
      fontSize: 18,
      color: Color(0xff005BBF),
      fontWeight: FontWeight.bold,
    ),
  );

  static final unpaidInvoice = GoogleFonts.inter(
    textStyle: TextStyle(
      fontSize: 18,
      color: Color(0xff191C23),
      fontWeight: FontWeight.bold,
    ),
  );

  static final quickActionText = GoogleFonts.inter(
    textStyle: TextStyle(
      fontSize: 16,
      color: Color(0xff414754),
      fontWeight: FontWeight.bold,
      letterSpacing: 0.6,
    ),
  );
}
