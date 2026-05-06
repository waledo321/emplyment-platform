import 'package:flutter/material.dart';
import 'package:responsive_x_toolkit/responsive_x.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';

class HomeHeroSection extends StatelessWidget {
  const HomeHeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      height: 210.h(context),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r(context)),
        gradient: const LinearGradient(
          colors: [AppColors.primaryNavy, Color(0xFF1F2E67)],
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20.r(context)),
              child: Image.network(
                'https://images.unsplash.com/photo-1581578731548-c64695cc6952?w=1200',
                fit: BoxFit.cover,
                color: Colors.black.withValues(alpha: 0.45),
                colorBlendMode: BlendMode.darken,
              ),
            ),
          ),
          Positioned.fill(
            child: Padding(
              padding: EdgeInsets.all(18.s(context)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.heroTitle,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 22.f(context),
                    ),
                  ),
                  SizedBox(height: 8.s(context)),

                  const Spacer(),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: l10n.searchHint,
                            isDense: true,
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r(context)),
                              borderSide: BorderSide.none,
                            ),
                            prefixIcon: Icon(
                              Icons.search,
                              size: 20.ic(context),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 8.s(context)),
                      ElevatedButton(
                        onPressed: () {},
                        child: Text(l10n.searchButton),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
