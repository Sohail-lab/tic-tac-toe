import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:tic_tac_toe/services/provider.dart';
import 'package:tic_tac_toe/services/sound_service.dart';
import 'package:tic_tac_toe/widgets/custom_form_field.dart';
import 'package:tic_tac_toe/widgets/theme.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final GlobalKey<FormState> _registerFormKey = GlobalKey();

  final soundService = locator<SoundService>();

  String? email, password, name;
  File? selectedImage;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: _buildUI(),
    );
  }

  Widget _buildUI() {
    return SafeArea(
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
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // _headerText(),
                  if (!isLoading) _registerForm(),
                  if (!isLoading) _loginAccountLink(),
                  if (isLoading)
                    const Expanded(
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _headerText() {
    return Padding(
      padding: EdgeInsets.only(bottom: 20),
      child: Text(
        "Create An Account",
        style: TextStyle(
          fontSize: 20,
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w800,
          decoration: TextDecoration.underline
        ),
      ),
    );
  }

  Widget _registerForm() {
    return Card(
      color: Colors.white.withValues(alpha: 0.8),
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _registerFormKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _headerText(),
              SizedBox(height: MediaQuery.of(context).size.height*0.05),
              CustomFormField(
                hintText: "Username",
                prefixIcon: Icons.person,
                height: MediaQuery.sizeOf(context).height * 0.1,
                onSaved: (value) {
                  setState(() {
                    name = value;
                  });
                },
              ),
              CustomFormField(
                  hintText: "Email",
                  prefixIcon: Icons.email,
                  height: MediaQuery.sizeOf(context).height * 0.1,
                  onSaved: (value) {
                    setState(() {
                      email = value;
                    });
                  }),
              CustomFormField(
                  hintText: "Password",
                  prefixIcon: Icons.lock,
                  height: MediaQuery.sizeOf(context).height * 0.1,
                  obscureText: true,
                  onSaved: (value) {
                    setState(() {
                      password = value;
                    });
                  }),
              SizedBox(height: MediaQuery.of(context).size.height*0.15),
              _registerButton(),
            ],
          ),
        ),
      ),
    );
  }


  Widget _registerButton() {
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
            'Register',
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

  Widget _loginAccountLink() {
    return Padding(
        padding: const EdgeInsets.only(top: 15),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Already have an account? ", style: TextStyle(fontFamily: 'Poppins'),),
            GestureDetector(
              onTap: () {
                soundService.playSound('click');
                Navigator.pop(context);
              },
              child: Text(
                "Log In",
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontFamily: 'Poppins',
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            )
          ],
        ));
  }
}
