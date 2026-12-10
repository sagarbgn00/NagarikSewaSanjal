import 'package:material_ui/material_ui.dart';

import 'package:nagarik_sewa_sanjal/core/theme/app_theme.dart';
import 'package:nagarik_sewa_sanjal/screens/splash/splash_screen.dart';

void main() {
  runApp(const NagarikSewaApp());
}

class NagarikSewaApp extends StatelessWidget {
  const NagarikSewaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NagarikSewa Sanjal',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}
