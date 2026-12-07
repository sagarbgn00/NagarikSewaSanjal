import 'package:material_ui/material_ui.dart';

import 'package:nagarik_sewa_sanjal/core/constants/app_colors.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({
    super.key,
    this.size = 72,
    this.showName = true,
  });

  final double size;
  final bool showName;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: size,
          width: size,
          decoration: BoxDecoration(
            color: AppColors.primaryGreen,
            borderRadius: BorderRadius.circular(size / 4),
          ),
          child: Icon(
            Icons.handshake_rounded,
            color: AppColors.white,
            size: size / 2,
          ),
        ),
        if (showName) ...[
          const SizedBox(height: 16),
          const Text(
            'NagarikSewa Sanjal',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryGreen,
            ),
          ),
        ],
      ],
    );
  }
}
