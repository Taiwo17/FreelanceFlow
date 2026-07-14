import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ClientsSearchField extends StatelessWidget {
  const ClientsSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search clients...',
        hintStyle: GoogleFonts.inter(
          fontSize: 13,
          color: const Color(0xff9AA1AE),
        ),
        prefixIcon: const Icon(Icons.search_rounded, color: Color(0xff687184)),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 13),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xffD9DDE7)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xff1A73E8), width: 1.5),
        ),
      ),
    );
  }
}
