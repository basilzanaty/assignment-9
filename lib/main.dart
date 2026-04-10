import 'package:evenlyproject/ui/providers/event_provider.dart';
import 'package:evenlyproject/ui/providers/language_provider.dart';
import 'package:evenlyproject/ui/providers/theme_provider.dart';
import 'package:evenlyproject/ui/screens/login/login_screen.dart';
import 'package:evenlyproject/ui/screens/on_boarding/splash_screen.dart';
import 'package:evenlyproject/ui/utils/app_theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(apiKey: "AIzaSyB8HoGV4waC0mM-IcXVvTXU9yhQxhVbzVk",
        appId: "1:282841141855:android:21466d6540e1450b7301ea",
        messagingSenderId: "",
        projectId: "eventlyapp-469cf"),
  );
  runApp(ChangeNotifierProvider( create: (_) => EventProvider(),
    child: ChangeNotifierProvider(create: (_)=>ThemeProvider(),
      child: ChangeNotifierProvider(
          create: (_)=>LanguageProvider(),
          child: const MyApp()),
    ),
  ));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late LanguageProvider provider;
late ThemeProvider themeProvider;
  @override
  Widget build(BuildContext context) {
    provider=Provider.of(context);
    themeProvider=Provider.of(context);
    return  MaterialApp(
home:SplashScreen(),
        localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: [Locale('en'), Locale('ar')],
    locale:Locale(provider.currentLocale),
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.themeMode,
    );
  }
}


