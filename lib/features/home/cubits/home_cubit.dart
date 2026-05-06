import 'dart:developer' as developer;

import 'package:flutter_bloc/flutter_bloc.dart';

import '../repo/home_repo.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required HomeRepo homeRepo})
      : _homeRepo = homeRepo,
        super(const HomeState());

  final HomeRepo _homeRepo;

  Future<void> load() async {
    emit(state.copyWith(isLoading: true));
    try {
      final data = await _homeRepo.getHomeStats();
      emit(state.copyWith(isLoading: false, openJobsCount: data.openJobsCount));
    } catch (error, stackTrace) {
      developer.log(
        'Failed to load home stats',
        name: 'features.home',
        level: 1000,
        error: error,
        stackTrace: stackTrace,
      );
      emit(state.copyWith(isLoading: false));
    }
  }
}
