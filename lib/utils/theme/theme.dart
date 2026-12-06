import 'package:flutter/material.dart';

import 'tokens.dart';

export 'tokens.dart';
export 'typography.dart';

abstract final class Themes {
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: AppColors.bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.c2,
          brightness: Brightness.light,
          surface: AppColors.bg,
        ),
        splashFactory: NoSplash.splashFactory,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
      );
}
