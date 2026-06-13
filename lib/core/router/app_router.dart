import 'package:go_router/go_router.dart';
import '../../features/game_search/presentation/screens/game_search_screen.dart';
import '../../features/progress/presentation/screens/home_screen.dart';
import '../../features/trophy_detail/presentation/screens/trophy_detail_screen.dart';
import '../../features/trophy_list/presentation/screens/trophy_list_screen.dart';
import '../widgets/app_shell.dart';
import '../widgets/placeholder_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const home = '/';
  static const search = '/search';
  static const roadmap = '/game/:gameId/roadmap';
  static const trophyList = '/game/:gameId/trophies';
  static const trophy = '/game/:gameId/trophy/:trophyId';
}

final appRouter = GoRouter(
  initialLocation: AppRoutes.home,
  debugLogDiagnostics: true,
  routes: [
    ShellRoute(
      builder: (context, state, child) => AppShell(child: child),
      routes: [
        GoRoute(
          path: AppRoutes.home,
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: AppRoutes.search,
          builder: (context, state) => const GameSearchScreen(),
        ),
      ],
    ),
    GoRoute(
      path: AppRoutes.roadmap,
      builder: (context, state) {
        final gameId = state.pathParameters['gameId']!;
        return PlaceholderScreen(name: 'Roadmap · $gameId');
      },
    ),
    GoRoute(
      path: AppRoutes.trophyList,
      builder: (context, state) {
        final gameId = state.pathParameters['gameId']!;
        return TrophyListScreen(gameId: gameId);
      },
    ),
    GoRoute(
      path: AppRoutes.trophy,
      builder: (context, state) {
        final gameId = state.pathParameters['gameId']!;
        final trophyId = state.pathParameters['trophyId']!;
        return TrophyDetailScreen(gameId: gameId, trophyId: trophyId);
      },
    ),
  ],
);
