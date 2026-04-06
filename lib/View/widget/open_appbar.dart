import 'package:flutter/material.dart';

class OpenAppbar extends StatelessWidget {
  const OpenAppbar({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Row(children: [Text(title, style: TextStyle(fontSize: 24))]);
  }
}
