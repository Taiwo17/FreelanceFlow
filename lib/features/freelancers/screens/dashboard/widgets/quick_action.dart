import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

enum QuickActions { newclient, newinvoice, newproject }

class QuickAction extends StatelessWidget {
  const QuickAction({
    super.key,
    required this.onTap,
    required this.actionTaken,
    required this.icons,
    required this.text,
  });

  final void Function()? onTap;
  final QuickActions actionTaken;
  final String icons;
  final String text;

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor;
    final Color borderColor;

    switch (actionTaken) {
      case QuickActions.newclient:
        backgroundColor = const Color(0xff1A73E8);
        borderColor = Colors.transparent;
        break;

      case QuickActions.newinvoice:
        backgroundColor = const Color(0xffC1C6D6);
        borderColor = const Color(0xffE6E8F2);
        break;

      case QuickActions.newproject:
        backgroundColor = const Color(0xffC1C6D6);
        borderColor = const Color(0xffC1C6D6);
        break;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Column(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: backgroundColor,
                  borderRadius: BorderRadius.circular(8),
                  border: BoxBorder.all(
                    width: 1,
                    color: borderColor,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(icons),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          text,
          style: GoogleFonts.inter(
            textStyle: TextStyle(
              color: Color(0xff191C23),
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }
}
