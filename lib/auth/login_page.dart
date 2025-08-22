import 'package:abanoub/auth/register.dart';
import 'package:abanoub/home_screen.dart';
import 'package:abanoub/widgets/custtom_elevated_buttton.dart';
import 'package:abanoub/widgets/default_text_field.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  static const String routeName = "login";

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "welcome back",
          style: Theme.of(
            context,
          ).textTheme.titleMedium!.copyWith(fontSize: 25),
        ),
        centerTitle: true,
      ),
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 33),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              DefaultTextField(
                hintText: "email",
                controller: email,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "please enter your email";
                  } else {
                    return null;
                  }
                },
              ),
              const SizedBox(height: 20),
              DefaultTextField(
                isPassword: true,
                hintText: "password",
                controller: password,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "please enter your password";
                  } else {
                    return null;
                  }
                },
              ),
              const SizedBox(height: 20),
              CusttomElevatedButtton(label: "login", onPressed: onPressed),
              const SizedBox(height: 20),
              TextButton(
                style: ElevatedButton.styleFrom(elevation: 55),
                onPressed: () {
                  Navigator.pushReplacementNamed(context, Register.routeName);
                },
                child: Text(
                  "don't hava an account ?",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void onPressed() {
    if (formKey.currentState!.validate()) {
      email.clear();
      password.clear();

      Navigator.pushNamed(context, HomeScreen.routeName);
    }
  }
}
