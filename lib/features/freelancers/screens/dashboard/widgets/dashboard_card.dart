import 'package:flutter/material.dart';
import 'package:freelanceflow/features/freelancers/screens/dashboard/styles/textstyle.dart';

enum CardStatus { active, unpaid, overdue }

class DashboardCard extends StatelessWidget {
  const DashboardCard({
    super.key,
    required this.status,
    required this.title,
    required this.subtitle,
    this.desc,
  });

  final CardStatus status;
  final String title;
  final String subtitle;
  final String? desc;

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor;
    final Color borderColor;
    final TextStyle titleStyle;
    final TextStyle subtitleStyle;

    switch (status) {
      case CardStatus.active:
        backgroundColor = Colors.white;
        borderColor = const Color(0xffC1C6D6);
        titleStyle = FDTextStyle.activeProjectText;
        subtitleStyle = FDTextStyle.dayText;
        break;

      case CardStatus.unpaid:
        backgroundColor = Colors.white;
        borderColor = const Color(0xffC1C6D6);
        titleStyle = FDTextStyle.activeProjectText.copyWith(
          color: Color(0xff191C23),
        );
        subtitleStyle = FDTextStyle.dayText;
        break;

      case CardStatus.overdue:
        backgroundColor = Color(0xffFFDAD6);
        borderColor = const Color(0xffBA1A1A);
        titleStyle = FDTextStyle.activeProjectText.copyWith(
          color: Color(0xffBA1A1A),
        );
        subtitleStyle = FDTextStyle.dayText.copyWith(
          color: Color(0xffBA1A1A),
        );
        break;
    }
    return GestureDetector(
      onTap: () {
        print('Clicked');
      },
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          border: BoxBorder.all(
            width: 1,
            color: borderColor,
          ),
          borderRadius: BorderRadius.circular(12),
        ),

        // height: 100,
        width: 120,

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(title, style: titleStyle),

            const SizedBox(height: 4),

            Text(subtitle, style: subtitleStyle),
            Text(desc ?? '', style: subtitleStyle),
          ],
        ),
      ),
    );
  }
}
