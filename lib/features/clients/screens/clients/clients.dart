import 'package:flutter/material.dart';
import 'package:freelanceflow/features/clients/screens/clients/widgets/client_card.dart';
import 'package:freelanceflow/features/clients/screens/clients/widgets/clients_search_field.dart';
import 'package:freelanceflow/features/clients/screens/clients/widgets/growth_index_card.dart';
import 'package:google_fonts/google_fonts.dart';

class ClientsScreen extends StatefulWidget {
  const ClientsScreen({super.key});

  @override
  State<ClientsScreen> createState() => _ClientsScreenState();
}

class _ClientsScreenState extends State<ClientsScreen> {
  int _selectedFilter = 0;

  static const _filters = ['All', 'Active', 'Retainers', 'Archived'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F8FC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 20,
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.asset(
                'assets/images/profile_img.png',
                width: 32,
                height: 32,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              'FreelanceFlow',
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: const Color(0xff005BBF),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none_rounded,
              color: Color(0xff005BBF),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 100),
          children: [
            Text(
              'Clients',
              style: GoogleFonts.inter(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: const Color(0xff191C23),
              ),
            ),
            const SizedBox(height: 16),
            const ClientsSearchField(),
            const SizedBox(height: 14),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(_filters.length, (index) {
                  final selected = _selectedFilter == index;
                  return Padding(
                    padding: EdgeInsets.only(
                      right: index == _filters.length - 1 ? 0 : 8,
                    ),
                    child: ChoiceChip(
                      label: Text(_filters[index]),
                      selected: selected,
                      onSelected: (_) =>
                          setState(() => _selectedFilter = index),
                      selectedColor: const Color(0xff1A73E8),
                      backgroundColor: const Color(0xffEDF0F7),
                      side: BorderSide.none,
                      labelStyle: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: selected
                            ? Colors.white
                            : const Color(0xff4A5260),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 7),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 16),
            const ClientCard(
              initials: 'KA',
              initialsColor: Color(0xffAFCBFF),
              clientName: 'Kola Ahmed',
              projectDetail: '3 Active Projects',
              status: 'ACTIVE',
              statusColor: Color(0xff087F5B),
              amount: '₦250k Due',
            ),
            const SizedBox(height: 10),
            const ClientCard(
              initials: 'TN',
              initialsColor: Color(0xffD9E7F7),
              clientName: 'TechNova Solutions',
              projectDetail: '1 Open Invoice',
              status: 'RETAINER',
              statusColor: Color(0xff005BBF),
              amount: 'Pending',
            ),
            const SizedBox(height: 10),
            const ClientCard(
              initials: 'BS',
              initialsColor: Color(0xffF9D7C6),
              clientName: 'Bello & Sons Ltd',
              projectDetail: 'Project completed',
              status: 'IDLE',
              statusColor: Color(0xff687184),
              amount: '₦0.00',
            ),
            const SizedBox(height: 10),
            const ClientCard.invitation(),
            const SizedBox(height: 16),
            const GrowthIndexCard(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xff0B77D5),
        foregroundColor: Colors.white,
        elevation: 3,
        shape: const CircleBorder(),
        child: const Icon(Icons.add_rounded),
      ),
    );
  }
}
