import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'controllers/task_controller.dart';
import 'utils/app_constants.dart';
import 'views/home_view.dart';
import 'views/task_view.dart';
import 'views/plan_view.dart';
import 'views/mood_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Colors.transparent,
    ),
  );
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TaskController()),
      ],
      child: const EvinCrApp(),
    ),
  );
}

class EvinCrApp extends StatelessWidget {
  const EvinCrApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EvinCr Wellness',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.dark(
          primary:              AppColors.primary,
          onPrimary:            AppColors.onPrimary,
          primaryContainer:     AppColors.primaryContainer,
          onPrimaryContainer:   AppColors.onPrimaryContainer,
          secondary:            AppColors.secondary,
          onSecondary:          AppColors.onSecondary,
          secondaryContainer:   AppColors.secondaryContainer,
          onSecondaryContainer: AppColors.onSecondaryContainer,
          tertiary:             AppColors.tertiary,
          onTertiary:           AppColors.onTertiary,
          tertiaryContainer:    AppColors.tertiaryContainer,
          onTertiaryContainer:  AppColors.onTertiaryContainer,
          surface:              AppColors.surfaceContainer,
          onSurface:            AppColors.onSurface,
          error:                AppColors.error,
          onError:              AppColors.onError,
          outline:              AppColors.outline,
          outlineVariant:       AppColors.outlineVariant,
        ),
        textTheme: TextTheme(
          displayLarge:  AppTypography.displayLg,
          headlineLarge: AppTypography.headlineLg,
          headlineMedium: AppTypography.headlineMd,
          bodyLarge:     AppTypography.bodyLg,
          bodyMedium:    AppTypography.bodyMd,
          labelSmall:    AppTypography.labelCaps,
        ),
        snackBarTheme: SnackBarThemeData(
          backgroundColor: AppColors.surfaceContainerHigh,
          contentTextStyle: AppTypography.bodyMd,
          shape: RoundedRectangleBorder(
            borderRadius: AppSpacing.borderRadiusLg,
          ),
        ),
      ),
      initialRoute: '/home',
      routes: {
        '/home':  (_) => const HomeView(),
        '/tasks': (_) => const TaskView(),
        '/plan':  (_) => const PlanView(),
        '/mood':  (_) => const MoodView(),
      },
    );
  }
}
