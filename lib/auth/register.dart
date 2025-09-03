import 'package:abanoub/firebase_functions.dart';
import 'package:abanoub/user_provider.dart';
import 'package:abanoub/widgets/default_text_field.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import '../home_screen.dart';
import '../widgets/custtom_elevated_buttton.dart';
import 'login_page.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class Register extends StatefulWidget {
  static const String routeName = "Register";

  const Register({super.key});

  @override
  State<Register> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<Register> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [Colors.white, Colors.blue]),
          ),
        ),
        title: Text(
          localizations.register,
          style: Theme.of(
            context,
          ).textTheme.titleMedium!.copyWith(fontSize: 25),
        ),
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [Colors.white, Colors.blue]),
        ),
        child: Form(
          key: formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 33),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // ===== NAME =====
                DefaultTextField(
                  keyboardType: TextInputType.name,
                  hintText: localizations.name,
                  controller: userProvider.registerName,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return localizations.field_required;
                    } else if (value.trim().length < 3) {
                      return localizations.name + " must be at least 3 chars";
                    } else {
                      return null;
                    }
                  },
                ),
                const SizedBox(height: 20),

                // ===== EMAIL =====
                DefaultTextField(
                  keyboardType: TextInputType.emailAddress,
                  hintText: localizations.email,
                  controller: userProvider.registerEmail,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return localizations.field_required;
                    }
                    // Email Regex للتحقق
                    String pattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
                    RegExp regex = RegExp(pattern);
                    if (!regex.hasMatch(value.trim())) {
                      return localizations.email + " not valid";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // ===== PASSWORD =====
                DefaultTextField(
                  keyboardType: TextInputType.visiblePassword,
                  isPassword: true,
                  hintText: localizations.password,
                  controller: userProvider.registerPassword,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return localizations.field_required;
                    } else if (value.length < 6) {
                      return "${localizations.password} must be at least 6 chars";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // ===== REGISTER BUTTON OR LOADING =====
                isLoading
                    ? const CircularProgressIndicator() // ⬅️ يظهر اللودينج
                    : CusttomElevatedButtton(
                      label: localizations.register,
                      onPressed: register,
                    ),

                const SizedBox(height: 20),

                // ===== NAV TO LOGIN =====
                TextButton(
                  style: ElevatedButton.styleFrom(elevation: 55),
                  onPressed: () {
                    Navigator.pushReplacementNamed(
                      context,
                      LoginPage.routeName,
                    );
                  },
                  child: Text(
                    localizations.already_have_account,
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

  void register() async {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    if (formKey.currentState!.validate()) {
      setState(() {
        isLoading = true; // ⬅️ تشغيل اللودينج
      });

      FireBaseFunctions.register(
            name: userProvider.registerName.text.trim(),
            email: userProvider.registerEmail.text.trim(),
            password: userProvider.registerPassword.text.trim(),
          )
          .then((user) {
            Provider.of<UserProvider>(context, listen: false).updateUser(user);
            Navigator.pushReplacementNamed(context, HomeScreen.routeName);
          })
          .catchError((e) {
            Fluttertoast.showToast(
              msg: AppLocalizations.of(context)!.somethingwentwrong,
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
