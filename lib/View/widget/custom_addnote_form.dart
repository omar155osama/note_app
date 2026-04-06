import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:note_app/cubits/add%20note%20cubit/add_note_cubit.dart';
import 'package:note_app/models/models.dart';
import 'package:note_app/View/widget/colors_listview.dart';
import 'package:note_app/View/widget/custom_button.dart';
import 'package:note_app/View/widget/custom_textfeild.dart';

class AddNoteForm extends StatefulWidget {
  const AddNoteForm({super.key});
  @override
  State<AddNoteForm> createState() => _AddNoteFormState();
}

class _AddNoteFormState extends State<AddNoteForm> {
  final GlobalKey<FormState> formKey = GlobalKey();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;
  String? title, subtitle;
  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          SizedBox(height: 36),
          CustomTextfeild(
            hint: "Title",
            onsaved: (value) {
              title = value;
            },
          ),
          SizedBox(height: 16),
          CustomTextfeild(
            hint: "Content",
            maxLines: 5,
            onsaved: (value) {
              subtitle = value;
            },
          ),
          ColorsListView(),
          BlocBuilder<AddNoteCubit, AddNoteState>(
            builder: (context, state) {
              return CustomButton(
                isloading: state is AddNoteLoading ? true : false,
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    formKey.currentState!.save();
                    var currentdate = DateTime.now();
                    var formateddate = DateFormat(
                      'MMMM d,y',
                    ).format(currentdate);
                    NoteModel noteModel = NoteModel(
                      title: title!,
                      subtitle: subtitle!,
                      date: formateddate.toString(),
                      color: AddNoteCubit().color!.toARGB32(),
                    );
                    BlocProvider.of<AddNoteCubit>(context).addNote(noteModel);
                  } else {
                    autovalidateMode = AutovalidateMode.always;
                  }
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
