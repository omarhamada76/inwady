import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:inwady/core/theme/app_theme.dart';
import 'package:inwady/core/utils/app_bloc_observer.dart';
import 'package:inwady/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:inwady/features/auth/presentation/pages/login_page.dart';
import 'injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Ar  abic date formatting
  await initializeDateFormatting('ar', null);

  // Check if onboarding is completed
  final prefs = await SharedPreferences.getInstance();
  final bool showOnboarding = !(prefs.getBool('onboarding_completed') ?? false);

  // Initialize dependency injection
  await di.init();

  // Initialize Bloc Observer
  Bloc.observer = AppBlocObserver();

  runApp(InWadyApp(showOnboarding: showOnboarding));
}

class InWadyApp extends StatelessWidget {
  final bool? showOnboarding;
  const InWadyApp({super.key, this.showOnboarding});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844), // iPhone 13/14 base size
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'InWady',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          locale: const Locale('ar', 'EG'), // Default to Arabic/Egypt
          // Support for RTL and LTR
          builder: (context, child) {
            return Directionality(
              textDirection: TextDirection.rtl,
              child: child!,
            );
          },
          home: (showOnboarding ?? true)
              ? const OnboardingPage()
              : const LoginPage(),
        );
      },
    );
  }
}
