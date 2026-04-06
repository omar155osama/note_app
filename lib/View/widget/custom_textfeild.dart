import 'package:flutter/material.dart';
import 'package:note_app/constant.dart';

class CustomTextfeild extends StatelessWidget {
  const CustomTextfeild({
    super.key,
    this.maxLines = 1,
    required this.hint,
    this.onsaved,
    this.onchanged,
  });

  final int maxLines;
  final String hint;
  final void Function(String?)? onsaved;
  final void Function(String?)? onchanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16.0, left: 16),
      child: TextFormField(
        onChanged: onchanged,
        onSaved: onsaved,
        validator: (value) {
          if (value?.isEmpty ?? true) {
            return "Field is Required";
          } else {
            return null;
          }
        },
        maxLines: maxLines,
        cursorColor: kPrimaryColor,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          hintText: hint,
          border: outlineBorder(),
          enabledBorder: outlineBorder(),
          focusedBorder: outlineBorder(kPrimaryColor),
        ),
      ),
    );
  }

  OutlineInputBorder outlineBorder([color]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: color ?? Colors.white),
    );
  }
}
