import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:note_app/constant.dart';
import 'package:note_app/models/models.dart';

part 'add_note_state.dart';

class AddNoteCubit extends Cubit<AddNoteState> {
  AddNoteCubit() : super(AddNoteInitial());

  Color? color = Color(0xfff3722c);
  addNote(NoteModel note) async {
    note.color = color!.toARGB32();
    emit(AddNoteLoading());
    try {
      var noteBox = Hive.box<NoteModel>(kNoteBox);
      await noteBox.add(note);
      color = Color(0xfff3722c);
      emit(AddNoteSuccess());
    } catch (e) {
      emit(AddNoteFailure(msgError: e.toString()));
    }
  }
}
