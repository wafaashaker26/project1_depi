import 'package:flutter/material.dart';

class CustomTextForm extends StatelessWidget {
  const CustomTextForm({
    super.key,
    required this.text,
    required this.hint,
    required this.iconData,
    this.abs = false,
  });

  final String text;
  final String hint;
  final IconData iconData;
  final bool abs;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        label: Text(text),
        prefixIcon: Icon(iconData),
        suffixIcon: iconData==Icons.lock?Icon(Icons.remove_red_eye):null
      ),
    );
  }
}
