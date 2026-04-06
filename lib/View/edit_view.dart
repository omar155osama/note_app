import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/cubits/note%20cubit/note_cubit_cubit.dart';
import 'package:note_app/models/models.dart';
import 'package:note_app/View/widget/custom_appbar.dart';
import 'package:note_app/View/widget/custom_textfeild.dart';
import 'package:note_app/View/widget/edit_colors_listview.dart';

class EditView extends StatefulWidget {
  const EditView({super.key, required this.note});
  final NoteModel note;

  @override
  State<EditView> createState() => _EditViewState();
}

class _EditViewState extends State<EditView> {
  String? title, subTitle;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            SizedBox(height: 60),
            CustomAppBar(
              title: "Edit Note",
              icon: Icons.check,
              onPressed: () {
                widget.note.title = title ?? widget.note.title;
                widget.note.subtitle = subTitle ?? widget.note.subtitle;
                widget.note.save();
                BlocProvider.of<NoteCubitCubit>(context).allNote();
                Navigator.pop(context);
              },
            ),
            SizedBox(height: 36),
            CustomTextfeild(
              hint: widget.note.title,
              onchanged: (value) {
                title = value;
              },
            ),
            SizedBox(height: 16),
            CustomTextfeild(
              hint: widget.note.subtitle,
              maxLines: 5,
              onchanged: (value) {
                subTitle = value;
              },
            ),
            EditColrsListView(note: widget.note),
          ],
        ),
      ),
    );
  }
}
