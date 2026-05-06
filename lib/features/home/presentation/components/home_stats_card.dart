import 'package:flutter/material.dart';
import 'package:responsive_x_toolkit/responsive_x.dart';

import '../../../../config/theme/app_colors.dart';

class HomeStatsCard extends StatelessWidget {
  const HomeStatsCard({
    required this.title,
    required this.value,
    super.key,
  });

  final String title;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 16.s(context),
        horizontal: 10.s(context),
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14.r(context)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            '$value+',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.primaryNavy,
              fontSize: 20.f(context),
            ),
          ),
          SizedBox(height: 4.s(context)),
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.mutedText,
            ),
          ),
        ],
      ),
    );
  }
}
