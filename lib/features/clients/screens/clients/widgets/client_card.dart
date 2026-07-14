import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ClientCard extends StatelessWidget {
  const ClientCard({
    super.key,
    required this.initials,
    required this.initialsColor,
    required this.clientName,
    required this.projectDetail,
    required this.status,
    required this.statusColor,
    required this.amount,
  }) : isInvitation = false;

  const ClientCard.invitation({super.key})
      : initials = '',
        initialsColor = const Color(0xffEEF1F6),
        clientName = 'Pending Invitation',
        projectDetail = 'Sent to chioma@design.ng',
        status = 'Resend',
        statusColor = const Color(0xff005BBF),
        amount = '',
        isInvitation = true;

  final String initials;
  final Color initialsColor;
  final String clientName;
  final String projectDetail;
  final String status;
  final Color statusColor;
  final String amount;
  final bool isInvitation;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: const Color(0xffDCE1EB)),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: initialsColor,
              borderRadius: BorderRadius.circular(7),
            ),
            child: isInvitation
                ? const Icon(Icons.person_add_alt_1_outlined,
                    size: 20, color: Color(0xff687184))
                : Text(
                    initials,
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      color: const Color(0xff394150),
                    ),
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  clientName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xff262B35),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  projectDetail,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: const Color(0xff737C8D),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                status,
                style: GoogleFonts.inter(
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  color: statusColor,
                ),
              ),
              const SizedBox(height: 8),
              if (amount.isNotEmpty)
                Text(
                  amount,
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff005BBF),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
