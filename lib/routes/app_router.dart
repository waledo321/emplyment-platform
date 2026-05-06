import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../core/services/service_locator.dart';
import '../features/home/cubits/home_cubit.dart';
import '../features/home/presentation/home_screen.dart';

abstract final class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          return BlocProvider<HomeCubit>(
            create: (_) => sl<HomeCubit>(),
            child: const HomeScreen(),
          );
        },
      ),
    ],
  );
}
