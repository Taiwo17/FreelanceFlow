enum CardStatus { active, unpaid, overdue }

class DashboardCard {
  final CardStatus status;
  final String title;
  final String subtitle;
  final String? desc;

  const DashboardCard({
    required this.status,
    required this.title,
    required this.subtitle,
    this.desc,
  });
}
