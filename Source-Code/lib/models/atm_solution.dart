import 'package:material_ui/material_ui.dart';

/// Represents a step-by-step guided solution for an ATM issue.
class AtmSolution {
  const AtmSolution({
    required this.id,
    required this.title,
    required this.urgency,
    required this.icon,
    required this.summary,
    required this.timelineHint,
    required this.steps,
  });

  final String id;
  final String title;
  final String urgency;
  final IconData icon;
  final String summary;
  final String timelineHint;
  final List<String> steps;

  static const List<AtmSolution> catalog = [
    AtmSolution(
      id: 'cash_not_received',
      title: 'Cash Not Received',
      urgency: 'Immediate',
      icon: Icons.money_off_csred_outlined,
      summary:
          'Account debited but no cash was dispensed by the ATM.',
      timelineHint: 'RBI TAT: Auto-reversal within T + 5 calendar days (₹100/day penalty after)',
      steps: [
        'Wait 60 seconds at the machine to confirm the cash shutter does not open late.',
        'Collect the printed slip (or note the ATM ID, date, time, and amount from your SMS alert).',
        'Check your bank app balance after 15–30 minutes to see if an instant reversal occurred.',
        'If still debited, raise a failed ATM transaction complaint via your bank app or customer care.',
        'Track reversal within T + 5 calendar days; escalate via RBI CMS (cms.rbi.org.in) if unresolved after 30 days.',
      ],
    ),
    AtmSolution(
      id: 'incorrect_cash',
      title: 'Incorrect Cash Dispensed',
      urgency: 'Immediate',
      icon: Icons.currency_rupee_outlined,
      summary:
          'Received less cash than debited, or received a torn/damaged note.',
      timelineHint: 'Report immediately with receipt, ATM ID, and note serial details',
      steps: [
        'Count the dispensed cash while still in view of the ATM’s overhead security camera.',
        'Keep the printed ATM receipt and SMS alert showing the debited amount.',
        'Note the ATM Terminal ID and exact time so the bank can verify cash-cassette logs and CCTV.',
        'Submit a partial-dispense or soiled-note complaint at the bank branch or official helpline the same day.',
      ],
    ),
    AtmSolution(
      id: 'retained_card',
      title: 'Retained Card',
      urgency: 'Urgent',
      icon: Icons.credit_card_off_outlined,
      summary:
          'The ATM kept your debit card and did not return it after the session.',
      timelineHint: 'Block or freeze the card immediately before leaving the kiosk',
      steps: [
        'Press Cancel once and wait up to 2 minutes to see if the ATM ejects the card.',
        'Never accept help from strangers offering to restart the machine or dial an unknown number.',
        'Open your official banking app (or call the bank’s verified helpline) and freeze/block the card immediately.',
        'Note the ATM ID and branch location, then request a replacement card or branch retrieval.',
      ],
    ),
    AtmSolution(
      id: 'failed_transaction',
      title: 'Failed Transaction',
      urgency: 'Standard',
      icon: Icons.sync_problem_outlined,
      summary:
          'Network timeout, power drop, or error code interrupted your ATM session.',
      timelineHint: 'Verify account statement before retrying at another ATM',
      steps: [
        'Wait for the ATM screen to return to the home/welcome state before stepping away.',
        'Check your SMS alerts or mobile banking statement before attempting a second withdrawal.',
        'Save any error code or reference number shown on the screen or receipt.',
        'If debited without completion, file a dispute with your bank and track the T + 5 day reversal window.',
      ],
    ),
    AtmSolution(
      id: 'suspicious_activity',
      title: 'Suspicious ATM Activity',
      urgency: 'Urgent',
      icon: Icons.gpp_maybe_outlined,
      summary:
          'Loose card slot, raised keypad, hidden camera, or suspicious bystanders.',
      timelineHint: 'Cancel immediately and do not enter your PIN',
      steps: [
        'Stop the transaction immediately and press Cancel before entering your PIN.',
        'Retrieve your card (if inserted) and walk away to a safe, well-lit location.',
        'Do not confront loiterers or remove suspected skimming devices yourself.',
        'Report the ATM ID and location to the bank’s official helpline or branch security.',
      ],
    ),
    AtmSolution(
      id: 'unauthorized_withdrawals',
      title: 'Unauthorized Withdrawals',
      urgency: 'Critical',
      icon: Icons.report_problem_outlined,
      summary:
          'You received an alert for an ATM withdrawal you did not make.',
      timelineHint: 'Notify bank within 3 working days for Zero Liability (RBI circular)',
      steps: [
        'Block or hotlist your card immediately via your official banking app or bank helpline.',
        'Notify the bank within 3 working days of receiving the alert to qualify for Zero Liability on third-party breaches.',
        'Obtain a written complaint reference number and request a 10-working-day shadow reversal.',
        'File a cybercrime/police report if advised, and escalate to cms.rbi.org.in (or 14448) if unresolved after 30 days.',
      ],
    ),
  ];
}
