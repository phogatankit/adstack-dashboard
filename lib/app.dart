import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'screens/dashboard/dashboard_screen.dart';

class AdstacksApp extends StatelessWidget {
  const AdstacksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Adstacks Dashboard',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const DashboardScreen(),
    );
  }
}