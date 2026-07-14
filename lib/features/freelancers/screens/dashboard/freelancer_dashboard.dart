import 'package:flutter/material.dart';
import 'package:freelanceflow/data/dashboard_card.dart';
import 'package:freelanceflow/features/freelancers/screens/dashboard/styles/textstyle.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:freelanceflow/features/freelancers/screens/dashboard/widgets/dashboard_card.dart';
import 'package:freelanceflow/features/freelancers/screens/dashboard/widgets/primary_floating_btn.dart';
import 'package:freelanceflow/features/freelancers/screens/dashboard/widgets/quick_action.dart';
import 'package:freelanceflow/features/freelancers/screens/dashboard/widgets/recent_activities.dart';
import 'package:google_fonts/google_fonts.dart';

class FreelancerDashboardScreen extends StatefulWidget {
  const FreelancerDashboardScreen({super.key});

  @override
  State<FreelancerDashboardScreen> createState() =>
      _FreelancerDashboardScreenState();
}

class _FreelancerDashboardScreenState extends State<FreelancerDashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffE6E8F2),
      appBar: AppBar(
        backgroundColor: Color(0xffE6E8F2),
        automaticallyImplyLeading: false,
        title: Column(
          children: [
            Row(
              children: [
                ClipRRect(
                  child: Image.asset(
                    'assets/images/profile_img.png',
                    width: 40,
                    height: 40,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Good morning', style: FDTextStyle.dayText),
                    const SizedBox(width: 5),
                    Text('Taiwo', style: FDTextStyle.nameText),
                  ],
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.notifications_none_outlined,
              size: 32,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                height: 180,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: BoxBorder.all(width: 1, color: Color(0xffE1E4E8)),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Stack(
                    children: [
                      Positioned(
                        top: 0,
                        right: 0,
                        child: Image.asset(
                          'assets/images/subtle.png',
                          fit: BoxFit.cover,
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.only(
                          top: 40.0,
                          left: 24,
                          right: 24,
                          bottom: 24,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'TOTAL EARNED THIS MONTH',
                              style: FDTextStyle.totalEarnText,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              '₦450,000',
                              style: FDTextStyle.totalAmt,
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                SvgPicture.asset('assets/icons/trending.svg'),
                                const SizedBox(width: 5),
                                Text('+12%', style: FDTextStyle.percentText),
                                const SizedBox(width: 5),
                                Text(
                                  'vs last month',
                                  style: FDTextStyle.monthText,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // active project, unpaid invoice and overdue
              SizedBox(
                height: 114,
                child: ListView.builder(
                  itemCount: dashboardsCard.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    final card = dashboardsCard[index];

                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: DashboardCard(
                        status: CardStatus.values[card.status.index],
                        title: card.title,
                        subtitle: card.subtitle,
                        desc: card.desc,
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 24),

              // Quick Action
              Text('QUICK ACTIONS', style: FDTextStyle.quickActionText),

              const SizedBox(height: 16),

              Row(
                children: [
                  QuickAction(
                    icons: 'assets/icons/new_client.svg',
                    onTap: () {},
                    text: 'New Client',
                    actionTaken: QuickActions.newclient,
                  ),

                  const SizedBox(width: 24),

                  QuickAction(
                    icons: 'assets/icons/invoice.svg',
                    onTap: () {},
                    text: 'New Invoice',
                    actionTaken: QuickActions.newinvoice,
                  ),

                  const SizedBox(width: 24),

                  QuickAction(
                    icons: 'assets/icons/new_project.svg',
                    onTap: () {},
                    text: 'New Project',
                    actionTaken: QuickActions.newinvoice,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Recent Activity
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('RECENT ACTIVITY', style: FDTextStyle.quickActionText),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'View All',
                      style: GoogleFonts.inter(
                        textStyle: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xff005BBF),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Activities
              Container(
                // height: 300,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: BoxBorder.all(
                    width: 1,
                    color: const Color(0xffC1C6D6),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RecentActivities(
                      activityName: 'INV-004 Sent to Google',
                      activities: RecentActivity.invoiceActivity,
                      time: '2 hour ago',
                      onTap: () {},
                    ),

                    Divider(thickness: 1),

                    RecentActivities(
                      activityName: 'INV-004 Sent to Google',
                      activities: RecentActivity.projectActivity,
                      time: '2 hour ago',
                      onTap: () {},
                    ),

                    Divider(thickness: 1),

                    RecentActivities(
                      activityName: 'INV-004 Sent to Google',
                      activities: RecentActivity.paymentActivity,
                      time: '2 hour ago',
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: PrimaryFloatingBtn(
        text: 'New Invoice',
        onTap: () {},
      ),
    );
  }
}
