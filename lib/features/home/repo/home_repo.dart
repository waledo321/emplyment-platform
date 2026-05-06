import '../models/home_stats_model.dart';

class HomeRepo {
  Future<HomeStatsModel> getHomeStats() async {
    return const HomeStatsModel(openJobsCount: 12);
  }
}
