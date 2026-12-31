import 'package:material_ui/material_ui.dart';

/// Categories in Cashora's curated Reference Library.
enum ReferenceCategory {
  atmSafety('ATM Safety Info', Icons.shield_outlined),
  customerRights('Customer Rights', Icons.gavel_outlined),
  officialBanking('Official Banking', Icons.account_balance_outlined),
  emergencyLinks('Emergency Reporting', Icons.report_outlined),
  usefulContacts('Useful Contacts', Icons.phone_in_talk_outlined);

  const ReferenceCategory(this.label, this.icon);
  final String label;
  final IconData icon;
}

/// Represents a verified reference item with safe external-resource handling.
class ReferenceResource {
  const ReferenceResource({
    required this.id,
    required this.category,
    required this.title,
    required this.description,
    required this.resourceValue,
    this.isExternalUrl = false,
  });

  final String id;
  final ReferenceCategory category;
  final String title;
  final String description;
  final String resourceValue;
  final bool isExternalUrl;

  static const List<ReferenceResource> catalog = [
    ReferenceResource(
      id: 'ref_atm_basics',
      category: ReferenceCategory.atmSafety,
      title: 'ATM Hardware & PIN Inspection Guide',
      description:
          'Check card slots for loose overlays, shield your PIN with your free hand, and prefer bank-branch ATMs.',
      resourceValue: 'Cashora Modules • Hardware Safety & PIN Protection',
    ),
    ReferenceResource(
      id: 'ref_tat_circular',
      category: ReferenceCategory.customerRights,
      title: 'RBI Failed ATM Reversal Rule (T + 5 Days)',
      description:
          'RBI/2019-20/67 mandates auto-reversal within T + 5 calendar days and ₹100/day compensation for delays.',
      resourceValue: 'https://www.rbi.org.in',
      isExternalUrl: true,
    ),
    ReferenceResource(
      id: 'ref_zero_liability',
      category: ReferenceCategory.customerRights,
      title: 'RBI Limiting Liability (3 Working Days)',
      description:
          'RBI/2017-18/15 grants Zero Liability for third-party breaches reported within 3 working days of alert.',
      resourceValue: 'https://www.rbi.org.in',
      isExternalUrl: true,
    ),
    ReferenceResource(
      id: 'ref_rbi_portal',
      category: ReferenceCategory.officialBanking,
      title: 'Reserve Bank of India (Official Website)',
      description:
          'Official central bank portal for circulars, notifications, and customer awareness guidelines.',
      resourceValue: 'https://www.rbi.org.in',
      isExternalUrl: true,
    ),
    ReferenceResource(
      id: 'ref_npci',
      category: ReferenceCategory.officialBanking,
      title: 'National Payments Corporation of India (NPCI)',
      description:
          'Official operator of RuPay, NFS ATM network, and retail payment systems in India.',
      resourceValue: 'https://www.npci.org.in',
      isExternalUrl: true,
    ),
    ReferenceResource(
      id: 'ref_cms',
      category: ReferenceCategory.emergencyLinks,
      title: 'RBI Integrated Ombudsman Portal (CMS)',
      description:
          'Escalate unresolved bank complaints after 30 days at no cost under RB-IOS 2021.',
      resourceValue: 'https://cms.rbi.org.in',
      isExternalUrl: true,
    ),
    ReferenceResource(
      id: 'ref_cyber_portal',
      category: ReferenceCategory.emergencyLinks,
      title: 'National Cyber Crime Reporting Portal',
      description:
          'Official Government of India portal to lodge and track financial cybercrime complaints.',
      resourceValue: 'https://cybercrime.gov.in',
      isExternalUrl: true,
    ),
    ReferenceResource(
      id: 'ref_1930',
      category: ReferenceCategory.usefulContacts,
      title: 'National Cyber Crime Helpline',
      description:
          '24x7 toll-free helpline for immediate golden-hour reporting of financial fraud.',
      resourceValue: '1930',
    ),
    ReferenceResource(
      id: 'ref_14448',
      category: ReferenceCategory.usefulContacts,
      title: 'RBI Contact Centre (Ombudsman Help)',
      description:
          'Toll-free RBI helpline for assistance with complaint filing and status tracking.',
      resourceValue: '14448',
    ),
    ReferenceResource(
      id: 'ref_112',
      category: ReferenceCategory.usefulContacts,
      title: 'Emergency Police / Public Safety',
      description:
          'Call if you face physical danger or active tampering at an ATM kiosk.',
      resourceValue: '112',
    ),
  ];
}
