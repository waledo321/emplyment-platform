import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:responsive_x_toolkit/responsive_x.dart';

import '../../../../config/theme/app_colors.dart';

class HomeServiceCard extends StatelessWidget {
  const HomeServiceCard({
    required this.title,
    required this.price,
    required this.imageUrl,
    required this.badge,
    super.key,
  });

  final String title;
  final String price;
  final String imageUrl;
  final String badge;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.r(context)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                CachedNetworkImage(
                  imageUrl: imageUrl,
                  height: 120.h(context),
                  width: double.infinity,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => SizedBox(
                    height: 120.h(context),
                    child: const Center(child: CircularProgressIndicator()),
                  ),
                  errorWidget: (context, url, error) => SizedBox(
                    height: 120.h(context),
                    child: Icon(
                      Icons.broken_image_outlined,
                      size: 24.ic(context),
                    ),
                  ),
                ),
                Positioned(
                  top: 8.s(context),
                  right: 8.s(context),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.s(context),
                      vertical: 4.s(context),
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.accentPink,
                      borderRadius: BorderRadius.circular(20.r(context)),
                    ),
                    child: Text(
                      badge,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(12.s(context)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 6.s(context)),
                  Text(
                    price,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.accentPink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
