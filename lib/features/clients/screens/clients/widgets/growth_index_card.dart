import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GrowthIndexCard extends StatelessWidget {
  const GrowthIndexCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xff1279DE),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'GROWTH INDEX',
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1,
                    color: const Color(0xffB8DAFF),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '+12%',
                  style: GoogleFonts.inter(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                Text(
                  '2 new clients this month',
                  style: GoogleFonts.inter(fontSize: 11, color: Colors.white),
                ),
              ],
            ),
          ),
          const Icon(Icons.trending_up_rounded, color: Color(0xff6EB5FF), size: 34),
        ],
      ),
    );
  }
}
