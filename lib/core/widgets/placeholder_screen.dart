import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class PlaceholderScreen extends StatelessWidget {
  final String name;
  const PlaceholderScreen({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.construction,
                size: 48, color: AppColors.textMuted),
            const SizedBox(height: 16),
            Text(name, style: AppTextStyles.heading2),
            const SizedBox(height: 8),
            Text('em construção', style: AppTextStyles.bodySecondary),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.push('/game/gow-ragnarok/trophies'),
              child: const Text('Testar rota de troféus'),
            ),
          ],
        ),
      ),
    );
  }
}
