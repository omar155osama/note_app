import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/cubits/note%20cubit/note_cubit_cubit.dart';

import 'package:note_app/View/widget/custom_listview.dart';
import 'package:note_app/View/widget/open_appbar.dart';

class NoteViewBody extends StatefulWidget {
  const NoteViewBody({super.key});

  @override
  State<NoteViewBody> createState() => _NoteViewBodyState();
}

class _NoteViewBodyState extends State<NoteViewBody> {
  @override
  void initState() {
    BlocProvider.of<NoteCubitCubit>(context).allNote();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          SizedBox(height: 60),
          OpenAppbar(title: "My Notes"),
          SizedBox(height: 20),
          Expanded(child: CustomListView()),
        ],
      ),
    );
  }
}
