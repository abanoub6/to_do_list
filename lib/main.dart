import 'package:abanoub/app_theme.dart';
import 'package:abanoub/auth/login_page.dart';
import 'package:abanoub/auth/register.dart';
import 'package:abanoub/home_screen.dart';
import 'package:abanoub/task_details.dart';
import 'package:abanoub/tasks_provider.dart';
import 'package:abanoub/theme_provider.dart';
import 'package:abanoub/user_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'localization _provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  //  dis connect the internet from the firebase so we work locally
  // await FirebaseFirestore.instance.disableNetwork();
  // كده عملت unlimited للي اقدر اخزنه local
  // FirebaseFirestore.instance.settings = Settings(
  //   cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
  // );
  final pref = await SharedPreferences.getInstance();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TasksProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider(preferences: pref)),
        ChangeNotifierProvider(create: (_) => ThemeProvider(preferences: pref)),
        ChangeNotifierProvider(
          create: (_) => LocalizationProvider(preferences: pref),
        ),
      ],

      child: ToDoList(),
    ),
  );
}

class ToDoList extends StatelessWidget {
  const ToDoList({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        HomeScreen.routeName: (context) => HomeScreen(),
        LoginPage.routeName: (context) => LoginPage(),
        Register.routeName: (context) => Register(),
        TaskDetails.routeName: (context) => TaskDetails(),
      },
      initialRoute:
          Provider.of<UserProvider>(context).isLoged
              ? HomeScreen.routeName
              : LoginPage.routeName,
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: [Locale('en'), Locale('ar')],
      locale: Locale(
        Provider.of<LocalizationProvider>(context).isArabic ? "ar" : "en",
      ),
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode:
          Provider.of<ThemeProvider>(context).isDarkMode
              ? ThemeMode.dark
              : ThemeMode.light,
    );
  }
}
