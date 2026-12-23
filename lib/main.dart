import 'package:material_ui/material_ui.dart';

import 'package:nagarik_sewa_sanjal/screens/splash/splash_screen.dart';
import 'package:nagarik_sewa_sanjal/theme/theme_data.dart';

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
      theme: getApplicationTheme(),
      home: const SplashScreen(),
    );
  }
}
