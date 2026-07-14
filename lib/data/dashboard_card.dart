import 'package:freelanceflow/models/dashboard_model.dart';

final List<DashboardCard> dashboardsCard = [
  DashboardCard(
    status: CardStatus.active,
    title: '4',
    subtitle: 'Active',
    desc: 'Project',
  ),
  DashboardCard(
    status: CardStatus.unpaid,
    title: '2',
    subtitle: 'Unpaid',
    desc: 'Invoices',
  ),
  DashboardCard(
    status: CardStatus.overdue,
    title: '1',
    subtitle: 'Overdue',
    desc: '',
  ),
];
