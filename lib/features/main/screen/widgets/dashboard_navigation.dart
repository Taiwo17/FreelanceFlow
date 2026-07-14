import 'package:flutter/material.dart';

class DashboardNavigation extends StatelessWidget {
  const DashboardNavigation({super.key});

  // final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xffE6E8F2),
      child: Row(
        children: [],
      ),
    );
  }
}

class BottomNavItem extends StatelessWidget {
  const BottomNavItem({
    super.key,
    required this.index,
    required this.currentIndex,
    required this.icon,
    required this.text,
    required this.onTap,
  });

  final int index;
  final int currentIndex;
  final String icon;
  final String text;
  final ValueChanged<int> onTap;

  // check if the current item is selected
  bool get selected => currentIndex == index;

  Color get color => selected ? Colors.blue : Colors.black54;

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
