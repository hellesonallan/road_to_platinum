import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_text_styles.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Road to Platinum',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: Scaffold(
        appBar: AppBar(title: const Text('Road to Platinum')),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('R2P', style: AppTextStyles.heading1),
              SizedBox(height: 16),
              Text('Bronze', style: AppTextStyles.trophyBronze),
              Text('Prata', style: AppTextStyles.trophySilver),
              Text('Ouro', style: AppTextStyles.trophyGold),
              Text('Platina', style: AppTextStyles.trophyPlatinum),
              SizedBox(height: 16),
              Text('Missable', style: AppTextStyles.missable),
            ],
          ),
        ),
      ),
    );
  }
}
