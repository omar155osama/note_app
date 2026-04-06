import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/View/edit_view.dart';
import 'package:note_app/cubits/note%20cubit/note_cubit_cubit.dart';
import 'package:note_app/models/models.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({super.key, required this.note});
  final NoteModel note;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return EditView(note: note);
            },
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.only(top: 18.0, bottom: 18.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Color(note.color),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            ListTile(
              title: Text(
                note.title,
                style: TextStyle(color: Colors.black, fontSize: 26),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(
                  top: 24.0,
                  bottom: 24.0,
                  right: 20.0,
                ),
                child: Text(
                  note.subtitle,
                  style: TextStyle(
                    color: Colors.black.withAlpha(180),
                    fontSize: 15,
                  ),
                ),
              ),
              trailing: IconButton(
                icon: Icon(Icons.delete, color: Colors.black, size: 40),
                onPressed: () {
                  note.delete();
                  BlocProvider.of<NoteCubitCubit>(context).allNote();
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 12, right: 16.0),
              child: Text(
                note.date,
                style: TextStyle(
                  color: Colors.black.withAlpha(180),
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
