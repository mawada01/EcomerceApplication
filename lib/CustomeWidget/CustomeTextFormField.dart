import 'package:flutter/services.dart';
import 'package:flutter/material.dart';

class Custometextformfield extends StatelessWidget {
  String title;
  Widget preicon;
  Widget? suficon;
  TextEditingController controller;

  Custometextformfield({
    required this.title,
    required this.preicon,
    this.suficon,
    required this.controller,
  });
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "required field";
        }
        return null;
      },
      decoration: InputDecoration(
        labelText: title,
        prefixIcon: preicon,
        suffixIcon: suficon,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}
