import 'package:flutter/material.dart';

class AppTextField extends StatelessWidget {

  final TextEditingController textEditingController;
  final TextInputType textInputType;
  final String hint;
  final bool obscureText;
  final Color textColor;
  final IconData prefixIcon;
  final IconData? suffixIcon;
  final String? errorText;

  AppTextField({
    required this.textEditingController,
    required this.prefixIcon,
    required this.hint,
    this.obscureText = false,
    this.textInputType = TextInputType.text,
    this.textColor = Colors.black,
    this.suffixIcon,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: textEditingController,
      keyboardType: textInputType,
      obscureText: obscureText,

      // maxLength: 45,
      // buildCounter: (context, {required int currentLength, required bool isFocused, required maxLength}) {
      //   return Text('$currentLength : 45');
      // },

      // expands: true,
      // minLines: null,
      // maxLines: null,

      onChanged: (value) {
        print(value);
      },

      style: TextStyle(color: textColor),

      decoration: InputDecoration(
        // constraints: BoxConstraints(minHeight: 10, maxHeight: 55),

        // helperText: 'username@ucas.ps',
        // helperStyle: TextStyle(color: Colors.grey),
        // helperMaxLines: 1,

        // labelText: 'Email',
        // hintStyle: TextStyle(fontSize: 16, color: Colors.grey.shade700),
        // floatingLabelBehavior: FloatingLabelBehavior.never,

        // counterText: '',

        // prefixText: 'ucas_',
        // suffixText: '@ucas.ps',

        contentPadding: EdgeInsetsDirectional.zero,

        hintText: hint,
        hintMaxLines: 1,
        hintStyle: TextStyle(color: Colors.grey, fontSize: 16),

        prefixIcon: Icon(prefixIcon),
        prefixIconColor: Colors.grey,

        suffixIcon: Icon(suffixIcon),
        suffixIconColor: Colors.grey,

        enabled: true,

        disabledBorder: getBorder(borderColor: Colors.red.shade100),
        enabledBorder: getBorder(),
        focusedBorder: getBorder(borderColor: Colors.blue),


        errorText: errorText,
        errorMaxLines: 1,
        errorBorder: getBorder(borderColor: Colors.red),
        focusedErrorBorder: getBorder(borderColor: Colors.red.shade700),

      ),
    );
  }
  OutlineInputBorder getBorder({Color borderColor = Colors.grey}){
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: borderColor, width: 1),
    );
  }
}
