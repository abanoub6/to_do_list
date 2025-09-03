import 'package:abanoub/firebase_functions.dart';
import 'package:abanoub/tasks_provider.dart';
import 'package:abanoub/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../app_theme.dart';
import '../../auth/login_page.dart';
import '../../localization _provider.dart';
import '../../user_provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  bool isArabic = false;

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final localProvider = Provider.of<LocalizationProvider>(context);
    final appLocal = AppLocalizations.of(context)!;

    return Column(
      children: [
        Stack(
          children: [
            Container(
              height: MediaQuery.of(context).size.height * .2,
              width: double.infinity,
              color: Theme.of(context).primaryColor,
            ),
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 20, top: 50),
              child: Text(
                appLocal.settings,
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: AppTheme.white,
                  fontSize: 30,
                ),
              ),
            ),
          ],
        ),
        Expanded(
          child: ListView(
            padding: EdgeInsets.all(16),
            children: [
              // 🔹 Theme Switch
              SwitchListTile(
                value: themeProvider.isDarkMode,
                title: Text(appLocal.dark_mode),
                secondary: Icon(Icons.dark_mode_outlined),
                onChanged: (value) {
                  themeProvider.changeTheme();
                },
              ),
              Divider(),

              // 🔹 Language Switch
              SwitchListTile(
                value: localProvider.isArabic,
                title: Text("العربية / English"),
                secondary: Icon(Icons.language_outlined),
                onChanged: (value) {
                  localProvider.changeLanguage();
                },
              ),
              Divider(),

              // 🔹 Logout Button
              ListTile(
                leading: Icon(Icons.logout_outlined, color: Colors.red),
                title: Text(
                  appLocal.logout,
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () {
                  FireBaseFunctions.logout();
                  Navigator.pushReplacementNamed(context, LoginPage.routeName);
                  final userProvider = Provider.of<UserProvider>(
                    context,
                    listen: false,
                  );
                  userProvider.updateUser(null);
                  Provider.of<TasksProvider>(
                    context,
                    listen: false,
                  ).tasks.clear();
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
