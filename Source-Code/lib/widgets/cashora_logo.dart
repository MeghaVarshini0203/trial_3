import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Reusable Cashora ATM safety shield logo widget.
class CashoraLogo extends StatelessWidget {
  const CashoraLogo({
    super.key,
    this.size = 96,
  });

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [AppColors.navyLight, AppColors.teal],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: AppColors.white.withValues(alpha: 0.25),
          width: 2.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.teal.withValues(alpha: 0.35),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.shield_rounded,
            size: size * 0.56,
            color: AppColors.white,
          ),
          Icon(
            Icons.verified_user_rounded,
            size: size * 0.28,
            color: AppColors.teal,
          ),
        ],
      ),
    );
  }
}
