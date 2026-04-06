import 'package:bloc/bloc.dart';
import 'package:hive/hive.dart';
import 'package:meta/meta.dart';
import 'package:note_app/constant.dart';
import 'package:note_app/models/models.dart';

part 'note_cubit_state.dart';

class NoteCubitCubit extends Cubit<NoteCubitState> {
  NoteCubitCubit() : super(NoteCubitInitial());
  List<NoteModel>? noteeee;
  allNote() {
    var noteBox = Hive.box<NoteModel>(kNoteBox);
    noteeee = noteBox.values.toList();
    emit(NoteCubitSuccess());
  }
}
