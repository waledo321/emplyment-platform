import 'package:flutter/material.dart';
import 'package:responsive_x_toolkit/responsive_x.dart';

class HomeCategoryItem extends StatelessWidget {
  const HomeCategoryItem({
    required this.label,
    required this.icon,
    required this.backgroundColor,
    super.key,
  });

  final String label;
  final IconData icon;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 72.w(context),
      child: Column(
        children: [
          Container(
            width: 48.w(context),
            height: 48.h(context),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(14.r(context)),
            ),
            child: Icon(icon, color: Colors.white, size: 22.ic(context)),
          ),
          SizedBox(height: 8.s(context)),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(fontSize: 11.f(context)),
          ),
        ],
      ),
    );
  }
}
