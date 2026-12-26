import 'package:flutter/material.dart';

import './theme/app_theme.dart';

class CinePulseApp extends StatelessWidget {
  const CinePulseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CinePulse',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const Scaffold(
        body: Center(child: Text('CinePulse Setup Complete')),
      ),
    );
  }
}
 