import 'package:hive/hive.dart';
import 'package:note_app/models/models.dart';

void registerAdapters() {
  Hive.registerAdapter(NoteModelAdapter());
}
