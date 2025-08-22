import 'package:abanoub/widgets/default_text_field.dart';
import 'package:flutter/material.dart';

import '../home_screen.dart';
import '../widgets/custtom_elevated_buttton.dart';
import 'login_page.dart';

class Register extends StatefulWidget {
  static const String routeName = "Register";

  @override
  State<Register> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<Register> {
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Sign in",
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
                hintText: "name",
                controller: name,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "please enter your name";
                  } else {
                    return null;
                  }
                },
              ),
              const SizedBox(height: 20),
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
              CusttomElevatedButtton(label: "Sign in", onPressed: onPressed),
              const SizedBox(height: 20),
              TextButton(
                style: ElevatedButton.styleFrom(elevation: 55),
                onPressed: () {
                  Navigator.pushReplacementNamed(context, LoginPage.routeName);
                },
                child: Text(
                  "already have an account?",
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
      name.clear();
      email.clear();
      password.clear();

      Navigator.pushNamed(context, HomeScreen.routeName);
    }
  }
}
