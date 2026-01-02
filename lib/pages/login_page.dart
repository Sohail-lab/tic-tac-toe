import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tic_tac_toe/pages/register_page.dart';
import 'package:tic_tac_toe/services/provider.dart';
import 'package:tic_tac_toe/services/sound_service.dart';
import 'package:tic_tac_toe/widgets/custom_form_field.dart';
import 'package:tic_tac_toe/widgets/theme.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final GlobalKey<FormState> _loginFormKey = GlobalKey();
  String? email, password;

  final soundService = locator<SoundService>();

  @override
  void initState() {
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                "assets/background/xo.gif",
                fit: BoxFit.cover, // Covers the entire screen
              ),
            ),
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7), // Adjust blur strength
                child: Container(
                  color: Colors.black.withValues(alpha: 0.2), // Adjust opacity here
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // _headerText(),
                    _loginForm(),
                    _createAccountLink(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _headerText() {
    return Padding(
      padding: EdgeInsets.only(bottom: 20),
      child: Text(
        "LOG IN",
        style: TextStyle(
          fontSize: 22,
          fontFamily: 'Poppins',
          fontWeight: FontWeight.bold,
          decoration: TextDecoration.underline,
        ),
      ),
    );
  }

  Widget _loginForm() {
    return Card(
      color: Colors.white.withValues(alpha: 0.8),
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _loginFormKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _headerText(),
              SizedBox(height: MediaQuery.of(context).size.height*0.05),
              CustomFormField(
                hintText: 'Email',
                prefixIcon: Icons.email,
                height: MediaQuery.sizeOf(context).height * 0.1,
                onSaved: (value) {
                  setState(() {
                    email = value;
                  });
                },
              ),
              const SizedBox(height: 15),
              CustomFormField(
                hintText: 'Password',
                prefixIcon: Icons.lock,
                height: MediaQuery.sizeOf(context).height * 0.1,
                obscureText: true,
                onSaved: (value) {
                  setState(() {
                    password = value;
                  });
                },
              ),
              SizedBox(height: MediaQuery.of(context).size.height*0.15),
              _loginButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _loginButton() {
    return ConstrainedBox(
      constraints: const BoxConstraints(
          maxWidth: 350
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14),
            backgroundColor: Theme.of(context).colorScheme.primary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          onPressed: () async {
            soundService.playSound('click');
          },
          child: const Text(
            'Login',
            style: TextStyle(
              fontSize: 16,
              fontFamily: 'Poppins',
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget _createAccountLink() {
    return Padding(
      padding: const EdgeInsets.only(top: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("Don't have an account? ", style: TextStyle(fontFamily: 'Poppins'),),
          GestureDetector(
            onTap: () {
              soundService.playSound('click');
              Navigator.push(context, CupertinoPageRoute(builder: (context) => RegisterPage()));
            },
            child: Text(
              "Sign Up",
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontFamily: 'Poppins',
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          )
        ],
      ),
    );
  }
}
