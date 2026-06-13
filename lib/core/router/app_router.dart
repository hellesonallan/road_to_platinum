import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/placeholder_screen.dart';

// Nomes das rotas — use sempre estas constantes no lugar de strings soltas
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
  debugLogDiagnostics:
      true, // mostra navegação no terminal — remover em produção
  routes: [
    // Home — jogos em andamento
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) => const PlaceholderScreen(name: 'Home'),
    ),

    // Busca de jogos
    GoRoute(
      path: AppRoutes.search,
      builder: (context, state) => const PlaceholderScreen(name: 'Busca'),
    ),

    // Roadmap do jogo
    GoRoute(
      path: AppRoutes.roadmap,
      builder: (context, state) {
        final gameId = state.pathParameters['gameId']!;
        return PlaceholderScreen(name: 'Roadmap · $gameId');
      },
    ),

    // Lista de troféus
    GoRoute(
      path: AppRoutes.trophyList,
      builder: (context, state) {
        final gameId = state.pathParameters['gameId']!;
        return PlaceholderScreen(name: 'Troféus · $gameId');
      },
    ),

    // Detalhe do troféu
    GoRoute(
      path: AppRoutes.trophy,
      builder: (context, state) {
        final gameId = state.pathParameters['gameId']!;
        final trophyId = state.pathParameters['trophyId']!;
        return PlaceholderScreen(name: 'Troféu $trophyId · $gameId');
      },
    ),
  ],
);
