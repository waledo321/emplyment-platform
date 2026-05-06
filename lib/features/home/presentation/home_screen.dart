import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:responsive_x_toolkit/responsive_x.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubits/home_cubit.dart';
import '../cubits/home_state.dart';
import 'components/home_category_item.dart';
import 'components/home_cta_banner.dart';
import 'components/home_hero_section.dart';
import 'components/home_how_it_work_step.dart';
import 'components/home_section_title.dart';
import 'components/home_service_card.dart';
import 'components/home_stats_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.primaryNavy,
        unselectedItemColor: AppColors.mutedText,
        selectedLabelStyle: Theme.of(
          context,
        ).textTheme.bodySmall?.copyWith(fontSize: 12.f(context)),
        unselectedLabelStyle: Theme.of(
          context,
        ).textTheme.bodySmall?.copyWith(fontSize: 12.f(context)),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final bool isTablet = ResponsiveHelper.isTablet(context);

          return ListView(
            padding: EdgeInsets.symmetric(
              horizontal: 16.s(context),
              vertical: 12.s(context),
            ),
            children: [
              const HomeHeroSection(),
              SizedBox(height: 16.s(context)),
              GridView.count(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                crossAxisCount: isTablet ? 2 : 4,
                crossAxisSpacing: 8.s(context),
                mainAxisSpacing: 8.s(context),
                childAspectRatio: 1.1,
                children: [
                  HomeStatsCard(title: l10n.statClients, value: 4900),
                  HomeStatsCard(title: l10n.statProjects, value: 1200),
                  HomeStatsCard(title: l10n.statPartners, value: 300),
                  HomeStatsCard(title: l10n.statExperts, value: 80),
                ],
              ),
              SizedBox(height: 16.s(context)),
              HomeSectionTitle(title: l10n.categoriesTitle),
              SizedBox(height: 12.s(context)),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    HomeCategoryItem(
                      label: l10n.categoryMaintenance,
                      icon: Icons.build_circle,
                      backgroundColor: const Color(0xFFE91E63),
                    ),
                    SizedBox(width: 10.s(context)),
                    HomeCategoryItem(
                      label: l10n.categoryElectrical,
                      icon: Icons.electrical_services,
                      backgroundColor: const Color(0xFF3F51B5),
                    ),
                    SizedBox(width: 10.s(context)),
                    HomeCategoryItem(
                      label: l10n.categoryPlumbing,
                      icon: Icons.plumbing,
                      backgroundColor: const Color(0xFF009688),
                    ),
                    SizedBox(width: 10.s(context)),
                    HomeCategoryItem(
                      label: l10n.categoryPainting,
                      icon: Icons.format_paint,
                      backgroundColor: const Color(0xFFFF5722),
                    ),
                    SizedBox(width: 10.s(context)),
                    HomeCategoryItem(
                      label: l10n.categoryCleaning,
                      icon: Icons.cleaning_services,
                      backgroundColor: const Color(0xFF4CAF50),
                    ),
                  ],
                ),
              ),
              SizedBox(height: ResponsiveHelper.sectionSpacing(context)),
              HomeSectionTitle(title: l10n.bestServicesTitle),
              SizedBox(height: 10.s(context)),
              GridView.count(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                crossAxisCount: isTablet ? 3 : 2,
                childAspectRatio: isTablet ? 0.78 : 0.72,
                crossAxisSpacing: 10.s(context),
                mainAxisSpacing: 10.s(context),
                children: [
                  HomeServiceCard(
                    title: l10n.serviceAcRepair,
                    price: l10n.priceOne,
                    imageUrl:
                        'https://images.unsplash.com/photo-1621905252472-943afaa20e71?w=800',
                    badge: l10n.badgeFeatured,
                  ),
                  HomeServiceCard(
                    title: l10n.serviceElectricMaintenance,
                    price: l10n.priceTwo,
                    imageUrl:
                        'https://images.unsplash.com/photo-1604079628040-94301bb21b91?w=900',
                    badge: l10n.badgeMostRequested,
                  ),
                  HomeServiceCard(
                    title: l10n.servicePlumbingFixes,
                    price: l10n.priceThree,
                    imageUrl:
                        'https://images.unsplash.com/photo-1581579188871-45ea61f2a5c8?w=800',
                    badge: l10n.badgeNew,
                  ),
                  HomeServiceCard(
                    title: l10n.serviceGeneralCleaning,
                    price: l10n.priceFour,
                    imageUrl:
                        'https://images.unsplash.com/photo-1527515545081-5db817172677?w=800',
                    badge: l10n.badgeFeatured,
                  ),
                ],
              ),
              SizedBox(height: ResponsiveHelper.sectionSpacing(context)),
              Container(
                padding: EdgeInsets.all(16.s(context)),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.r(context)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HomeSectionTitle(title: l10n.whyChooseUsTitle),
                    SizedBox(height: 10.s(context)),
                    Text(l10n.whyChooseUsLine1),
                    SizedBox(height: 6.s(context)),
                    Text(l10n.whyChooseUsLine2),
                    SizedBox(height: 6.s(context)),
                    Text(l10n.whyChooseUsLine3),
                  ],
                ),
              ),
              SizedBox(height: ResponsiveHelper.sectionSpacing(context)),
              HomeSectionTitle(title: l10n.howItWorksTitle),
              SizedBox(height: 12.s(context)),
              Row(
                children: [
                  HomeHowItWorkStep(
                    icon: Icons.search,
                    title: l10n.stepSearchTitle,
                    subtitle: l10n.stepSearchSubtitle,
                  ),
                  SizedBox(width: 8.s(context)),
                  HomeHowItWorkStep(
                    icon: Icons.event_available,
                    title: l10n.stepBookTitle,
                    subtitle: l10n.stepBookSubtitle,
                  ),
                  SizedBox(width: 8.s(context)),
                  HomeHowItWorkStep(
                    icon: Icons.task_alt,
                    title: l10n.stepDoneTitle,
                    subtitle: l10n.stepDoneSubtitle,
                  ),
                ],
              ),
              SizedBox(height: ResponsiveHelper.sectionSpacing(context)),
              HomeCtaBanner(
                title: l10n.ctaTitle,
                subtitle: l10n.ctaSubtitle,
                buttonLabel: l10n.ctaButton,
              ),
              SizedBox(height: 14.s(context)),
              Center(
                child: Text(
                  '${l10n.openJobsLabel}: ${state.openJobsCount}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.mutedText,
                    fontSize: 12.f(context),
                  ),
                ),
              ),
              SizedBox(height: 12.s(context)),
            ],
          );
        },
      ),
    );
  }
}
