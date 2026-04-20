import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'theme.dart';
import 'services/app_state.dart';
import 'services/notification_service.dart';
import 'services/tts_service.dart';
import 'screens/onboarding_screen.dart';
import 'screens/main_shell.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock to portrait
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  // Status bar style
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));

  // Init services
  await NotificationService.init();
  await TTSService.init();

  // Check if onboarding done
  final prefs = await SharedPreferences.getInstance();
  final onboardingDone = prefs.getBool('onboarding_done') ?? false;

  // Schedule notifications once onboarding is complete.
  // requestPermission shows the system dialog; scheduleAll rebuilds all alarms.
  if (onboardingDone) {
    await NotificationService.requestPermission();
    final streak = prefs.getInt('streak') ?? 0;
    await NotificationService.scheduleAll(0, streak);
  }

  runApp(
    ChangeNotifierProvider(
      create: (_) => AppState()..loadState(),
      child: PrajnaSutraApp(onboardingDone: onboardingDone),
    ),
  );
}

class PrajnaSutraApp extends StatelessWidget {
  final bool onboardingDone;
  const PrajnaSutraApp({super.key, required this.onboardingDone});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prajna Sutra',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: onboardingDone ? const MainShell() : const OnboardingScreen(),
    );
  }
}
