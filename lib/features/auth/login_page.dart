import 'package:abanoub/features/auth/register.dart';
import 'package:abanoub/home_screen.dart';
import 'package:abanoub/widgets/custtom_elevated_buttton.dart';
import 'package:abanoub/widgets/default_text_field.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../Data/providers/user_provider.dart';
import '../../core/firebase_functions.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  static const String routeName = "login";

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isLoading = false;

  UserProvider? _userProvider; // نخزن الريفرنس هنا

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // نخزن ال provider مره واحدة ونستخدمه بعد كده
    _userProvider ??= Provider.of<UserProvider>(context, listen: false);
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final userProvider = Provider.of<UserProvider>(context);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [Colors.white, Colors.blue]),
          ),
        ),
        title: Text(
          localizations.welcomeback,
          style: Theme.of(
            context,
          ).textTheme.titleMedium!.copyWith(fontSize: 25),
        ),
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Colors.white, Colors.blue]),
        ),
        child: Form(
          key: formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 33),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                DefaultTextField(
                  keyboardType: TextInputType.emailAddress,
                  hintText: localizations.email,
                  controller: userProvider.LogEmail,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return localizations.field_required;
                    }
                    final emailRegex = RegExp(
                      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                    );
                    if (!emailRegex.hasMatch(value.trim())) {
                      return localizations.invalid_mail;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                DefaultTextField(
                  keyboardType: TextInputType.visiblePassword,
                  isPassword: true,
                  hintText: localizations.password,
                  controller: userProvider.LogPassword,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return localizations.field_required;
                    }
                    if (value.length < 6) {
                      return localizations.password_too_short;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                isLoading
                    ? const CircularProgressIndicator()
                    : CusttomElevatedButtton(
                      label: localizations.sign_in,
                      onPressed: login,
                    ),
                const SizedBox(height: 20),
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, Register.routeName);
                  },
                  child: Text(
                    localizations.dont_have_account,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void login() {
    if (formKey.currentState!.validate()) {
      setState(() {
        isLoading = true;
      });

      FireBaseFunctions.login(
            email: _userProvider!.LogEmail.text.trim(),
            password: _userProvider!.LogPassword.text.trim(),
          )
          .then((user) {
            _userProvider!.updateUser(user);
            _userProvider!.saveLogin();
            Navigator.pushReplacementNamed(context, HomeScreen.routeName);
          })
          .catchError((error) {
            Fluttertoast.showToast(
              msg: AppLocalizations.of(context)!.incorrectEmailOrPassword,
              toastLength: Toast.LENGTH_LONG,
              gravity: ToastGravity.CENTER,
              timeInSecForIosWeb: 5,
              backgroundColor: Colors.red,
              textColor: Colors.white,
              fontSize: 16.0,
            );
          })
          .whenComplete(() {
            if (mounted) {
              setState(() {
                isLoading = false;
              });
            }
          });
    }
  }
}
