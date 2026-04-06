import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/cubits/add%20note%20cubit/add_note_cubit.dart';
import 'package:note_app/cubits/note%20cubit/note_cubit_cubit.dart';
import 'package:note_app/View/widget/custom_addnote_form.dart';

class CustomAddnote extends StatelessWidget {
  const CustomAddnote({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AddNoteCubit, AddNoteState>(
      listener: (context, state) {
        if (state is AddNoteFailure) {}
        if (state is AddNoteSuccess) {
          BlocProvider.of<NoteCubitCubit>(context).allNote();
          Navigator.pop(context);
        }
      },
      builder: (context, state) {
        return AbsorbPointer(
          absorbing: state is AddNoteLoading ? true : false,
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: SingleChildScrollView(child: AddNoteForm()),
          ),
        );
      },
    );
  }
}
