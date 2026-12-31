import 'package:material_ui/material_ui.dart';

/// Represents an Indian banking customer right backed by RBI guidelines.
class CustomerRight {
  const CustomerRight({
    required this.id,
    required this.title,
    required this.category,
    required this.icon,
    required this.summary,
    required this.details,
    required this.sourceTitle,
    required this.referenceDate,
    required this.referenceUrl,
  });

  final String id;
  final String title;
  final String category;
  final IconData icon;
  final String summary;
  final List<String> details;
  final String sourceTitle;
  final String referenceDate;
  final String referenceUrl;

  static const List<CustomerRight> catalog = [
    CustomerRight(
      id: 'failed_transactions',
      title: 'Failed ATM Transactions (T + 5 Days)',
      category: 'Failed Transactions',
      icon: Icons.currency_rupee_outlined,
      summary:
          'Banks must auto-reverse failed ATM debits within T + 5 calendar days or pay ₹100/day.',
      details: [
        'If your account is debited at an ATM/Micro-ATM without cash dispensing, the bank must proactively reverse the amount within T + 5 calendar days (T = transaction date).',
        'If reversal is delayed beyond T + 5 days, the bank must pay ₹100 per day of delay automatically (suo moto) without requiring a separate claim.',
      ],
      sourceTitle:
          'RBI Circular RBI/2019-20/67 (DPSS.CO.PD No.629/02.01.014/2019-20)',
      referenceDate: 'September 20, 2019 (Effective October 15, 2019)',
      referenceUrl: 'https://www.rbi.org.in',
    ),
    CustomerRight(
      id: 'unauthorized_withdrawals',
      title: 'Unauthorized Withdrawals & Zero Liability',
      category: 'Unauthorized Withdrawals',
      icon: Icons.gpp_good_outlined,
      summary:
          'Zero liability if reported within 3 working days for third-party breaches; 10-day shadow reversal.',
      details: [
        'Zero Liability applies when fraud/negligence is on the bank’s part, or in a third-party breach if you notify the bank within 3 working days of receiving the alert.',
        'Reporting within 4 to 7 working days carries capped limited liability; beyond 7 working days follows the bank’s Board-approved policy.',
        'Banks must credit (shadow reversal) the disputed amount within 10 working days of notification and resolve the complaint within 90 days. The burden of proving customer liability lies on the bank.',
      ],
      sourceTitle:
          'RBI Circular RBI/2017-18/15 (DBR.No.Leg.BC.78/09.07.005/2017-18)',
      referenceDate: 'July 6, 2017',
      referenceUrl: 'https://www.rbi.org.in',
    ),
    CustomerRight(
      id: 'complaints',
      title: 'Lodging Bank Complaints',
      category: 'Complaints',
      icon: Icons.assignment_outlined,
      summary:
          'Submit formal written complaints to your bank first and track the 30-day resolution window.',
      details: [
        'Always lodge a formal complaint with your bank branch, official banking app, or verified customer care and obtain a complaint reference number.',
        'Keep the date of complaint submission documented, as the bank has up to 30 days to reply or resolve the issue before Ombudsman escalation.',
      ],
      sourceTitle: 'Reserve Bank – Integrated Ombudsman Scheme, 2021 (RB-IOS)',
      referenceDate: 'November 12, 2021',
      referenceUrl: 'https://cms.rbi.org.in',
    ),
    CustomerRight(
      id: 'receipts',
      title: 'ATM Receipts & Transaction Evidence',
      category: 'Receipts',
      icon: Icons.receipt_long_outlined,
      summary:
          'Retain printed/SMS transaction records to support failed-dispense or dispute claims.',
      details: [
        'Keep the printed ATM receipt, SMS/app alert, date, time, amount, and ATM Terminal ID if cash is not dispensed or partially dispensed.',
        'If the machine runs out of paper, note the ATM ID displayed on the kiosk or screen and save your bank SMS/statement entry.',
      ],
      sourceTitle:
          'RBI Harmonisation of Turn Around Time (TAT) & Customer Compensation Framework',
      referenceDate: 'September 20, 2019',
      referenceUrl: 'https://www.rbi.org.in',
    ),
    CustomerRight(
      id: 'customer_responsibilities',
      title: 'Customer Responsibilities',
      category: 'Customer Responsibilities',
      icon: Icons.person_outline,
      summary:
          'Protect your PIN/OTP, enable bank alerts, and report lost cards or fraud immediately.',
      details: [
        'If loss occurs due to customer negligence (such as sharing a PIN, OTP, or password), the customer bears the loss until the incident is reported to the bank.',
        'Enable instant SMS/email alerts for all electronic transactions and block your card immediately if lost, stolen, or retained by an ATM.',
      ],
      sourceTitle:
          'RBI Circular RBI/2017-18/15 (DBR.No.Leg.BC.78/09.07.005/2017-18)',
      referenceDate: 'July 6, 2017',
      referenceUrl: 'https://www.rbi.org.in',
    ),
    CustomerRight(
      id: 'grievance_procedures',
      title: 'RBI Ombudsman & Grievance Redressal',
      category: 'Grievance Procedures',
      icon: Icons.account_balance_outlined,
      summary:
          'Escalate unresolved bank complaints to the RBI Integrated Ombudsman via cms.rbi.org.in or 14448.',
      details: [
        'If your bank rejects your complaint, gives an unsatisfactory reply, or does not respond within 30 days, you can file a free complaint with the RBI Ombudsman.',
        'Submit complaints online at https://cms.rbi.org.in, by email to crpc@rbi.org.in, or call the RBI toll-free helpline 14448 for assistance.',
        'File within 1 year of receiving the bank’s reply (or 1 year and 30 days from your original complaint date if no reply was received).',
      ],
      sourceTitle: 'Reserve Bank – Integrated Ombudsman Scheme, 2021 (RB-IOS)',
      referenceDate: 'November 12, 2021',
      referenceUrl: 'https://cms.rbi.org.in',
    ),
  ];
}
