import 'package:flutter/material.dart';
import 'package:note_app/constant.dart';
import 'package:note_app/View/widget/custom_addnote.dart';
import 'package:note_app/View/widget/note_view_body.dart';

class NoteView extends StatelessWidget {
  const NoteView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            isScrollControlled: true,
            context: context,
            builder: (context) {
              return CustomAddnote();
            },
          );
        },
        shape: CircleBorder(),
        backgroundColor: kPrimaryColor,
        child: Icon(Icons.add, color: Colors.black),
      ),
      body: NoteViewBody(),
    );
  }
}
