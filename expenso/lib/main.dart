import 'package:expenso/provider/hide_password_provider.dart';
import 'package:expenso/utils/theme/theme.dart';
import 'package:expenso/views/login_screen.dart';
import 'package:expenso/views/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => HidePassword())],

      child: MaterialApp(
        title: 'Expenso',
        home: SplashScreen(),
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
      ),
    );
  }
}
