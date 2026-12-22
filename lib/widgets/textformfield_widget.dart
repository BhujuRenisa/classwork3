import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class TextformfieldWidget extends StatelessWidget {
  final TextEditingController controller;
   final String labelText; 
   final String erroText; 
   final isObscure; 

  const TextformfieldWidget({
    super.key, 
    required this.controller, 
    required this.labelText, 
    required this.erroText, 
    this.isObscure = false, 
    });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller, 
      obscureText: isObscure,
      keyboardType: isObscure
      ? TextInputType.text
      : TextInputType.number, 
      decoration: InputDecoration(
        labelText: labelText, 
        border: OutlineInputBorder(), 
      ), 
      validator: (value) {
        if(value == null || value.isEmpty){
          return erroText; 
        }
        if(!isObscure && double.tryParse(value) == null){
          return "please enter a valid number"; 
        }
        return null; 
      }
    ); 
  }
}