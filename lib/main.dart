import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'utils/theme/theme.dart';
import 'views/screens/home_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shakil Mahmud · Flutter Developer & Software Engineer',
      theme: Themes.light,
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        dragDevices: PointerDeviceKind.values.toSet(),
        scrollbars: false,
      ),
      home: const HomePage(),
    );
  }
}
