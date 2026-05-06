import 'package:equatable/equatable.dart';

class HomeState extends Equatable {
  const HomeState({this.isLoading = false, this.openJobsCount = 0});

  final bool isLoading;
  final int openJobsCount;

  HomeState copyWith({bool? isLoading, int? openJobsCount}) {
    return HomeState(
      isLoading: isLoading ?? this.isLoading,
      openJobsCount: openJobsCount ?? this.openJobsCount,
    );
  }

  @override
  List<Object?> get props => [isLoading, openJobsCount];
}
