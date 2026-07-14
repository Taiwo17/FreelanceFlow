import 'package:flutter/material.dart';
import 'package:freelanceflow/features/clients/screens/clients/clients.dart';
import 'package:freelanceflow/features/freelancers/screens/dashboard/freelancer_dashboard.dart';
import 'package:freelanceflow/features/invoices/invoices.dart';
import 'package:freelanceflow/features/projects/screens/projects.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

///
/// This model represents ONE tab in the app.
///
/// Each destination contains:
/// - label -> Text shown in the navigation
/// - icon -> Icon shown in the navigation
/// - page -> Screen to display when selected
///
class NavDestination {
  const NavDestination({
    required this.label,
    required this.icon,
    required this.page,
  });

  final String label;
  final IconData icon;
  final Widget page;
}

class _MainScreenState extends State<MainScreen> {
  /// Keeps track of the currently selected tab.
  int _selectedIndex = 0;

  ///
  /// The beauty of this approach is that you only edit ONE list.
  ///
  /// Want to add another page?
  /// Just add another NavDestination here.
  ///
  final List<NavDestination> destinations = const [
    NavDestination(
      label: 'Dashboard',
      icon: Icons.dashboard_outlined,
      page: FreelancerDashboardScreen(),
    ),
    NavDestination(
      label: 'Clients',
      icon: Icons.people_outline,
      page: ClientsScreen(),
    ),
    NavDestination(
      label: 'Project',
      icon: Icons.folder_copy_outlined,
      page: ProjectsScreen(),
    ),
    NavDestination(
      label: 'Invoice',
      icon: Icons.inventory_outlined,
      page: InvoiceScreen(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack keeps every page alive.
      // This means scroll positions, text fields, etc. are preserved.
      body: IndexedStack(
        index: _selectedIndex,

        // Extract only the pages from our destinations list.
        children: destinations.map((e) => e.page).toList(),
      ),

      bottomNavigationBar: Container(
        height: 75,
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              blurRadius: 10,
              color: Colors.black12,
            ),
          ],
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,

          ///
          /// List.generate automatically provides the index.
          ///
          /// So there is NO need to manually write:
          /// index: 0
          /// index: 1
          /// index: 2
          ///
          children: List.generate(
            destinations.length,
            (index) {
              final destination = destinations[index];

              final isSelected = index == _selectedIndex;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedIndex = index;
                  });
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      destination.icon,
                      color: isSelected ? Colors.blue : Colors.grey,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      destination.label,
                      style: TextStyle(
                        color: isSelected ? Colors.blue : Colors.grey,
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
