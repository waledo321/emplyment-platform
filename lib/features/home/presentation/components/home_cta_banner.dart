import 'package:flutter/material.dart';
import 'package:responsive_x_toolkit/responsive_x.dart';

import '../../../../config/theme/app_colors.dart';

class HomeCtaBanner extends StatelessWidget {
  const HomeCtaBanner({
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
    super.key,
  });

  final String title;
  final String subtitle;
  final String buttonLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(18.s(context)),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18.r(context)),
        gradient: const LinearGradient(
          colors: [AppColors.accentPink, Color(0xFFC21874)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 8.s(context)),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.95),
            ),
          ),
          SizedBox(height: 12.s(context)),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.white),
              foregroundColor: Colors.white,
            ),
            child: Text(buttonLabel),
          ),
        ],
      ),
    );
  }
}
