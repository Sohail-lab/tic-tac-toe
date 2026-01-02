import 'package:flutter/material.dart';

class CustomFormField extends StatelessWidget {
  final String hintText;
  final double height;
  final bool obscureText;
  final IconData prefixIcon;
  final void Function(String?) onSaved;

  const CustomFormField(
      {super.key,
      required this.hintText,
      required this.height,
      required this.onSaved,
      required this.prefixIcon,
      this.obscureText = false});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(
        maxWidth: 350
      ),
      child: SizedBox(
        height: height,
        child: TextFormField(
          onSaved: onSaved,
          obscureText: obscureText,
          validator: (value) {
            if (value != null) {
              return null;
            }
            return "Enter a valid ${hintText.toLowerCase()}";
          },
          decoration: InputDecoration(
            hintText: hintText,
            hintMaxLines: 1,
            border: const UnderlineInputBorder(),
            hintStyle: TextStyle(fontFamily: 'Poppins')
          ),
        ),
      ),
    );
  }
}
