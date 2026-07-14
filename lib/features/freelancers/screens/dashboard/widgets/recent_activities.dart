import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

enum RecentActivity {
  invoiceActivity,
  projectActivity,
  paymentActivity,
}

class RecentActivities extends StatelessWidget {
  const RecentActivities({
    super.key,
    // required this.assetName,
    required this.activityName,
    required this.time,
    required this.onTap,
    required this.activities,
  });

  // final String assetName;
  final String activityName;
  final String time;
  final void Function()? onTap;
  final RecentActivity activities;

  @override
  Widget build(BuildContext context) {
    final String assetName;

    switch (activities) {
      case RecentActivity.invoiceActivity:
        assetName = 'assets/icons/invoice_s_one.svg';
        break;

      case RecentActivity.projectActivity:
        assetName = 'assets/icons/project_design.svg';
        break;

      case RecentActivity.paymentActivity:
        assetName = 'assets/icons/payment_rec.svg';
        break;
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: SizedBox(
          width: 70,
          height: 70,
          child: Center(
            child: SvgPicture.asset(
              assetName,
              width: 100,
              height: 100,
            ),
          ),
        ),
        title: Text(activityName),
        subtitle: Text(time),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 18,
          color: Colors.grey,
        ),
        onTap: onTap,
      ),
    );
  }
}
