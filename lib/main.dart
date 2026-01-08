import 'package:flutter/material.dart';
import 'package:roomzy/core/config/route/app_routes.dart';
import 'package:roomzy/core/config/theme/app_themes.dart';
import 'package:roomzy/service_locator/sl_config.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await initializeDependencies();

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Spotify - Music Player',
      debugShowCheckedModeBanner: false,
      theme: AppThemes.lightTheme,
      darkTheme: AppThemes.darkTheme,
      routerConfig: AppRoutes.router,
    );
  }
}

// EMULATOR ID : ZD222FJZQV
