import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/cubits/note%20cubit/note_cubit_cubit.dart';
import 'package:note_app/models/models.dart';
import 'package:note_app/View/widget/custom_card.dart';

class CustomListView extends StatelessWidget {
  const CustomListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NoteCubitCubit, NoteCubitState>(
      builder: (context, state) {
        List<NoteModel> note =
            BlocProvider.of<NoteCubitCubit>(context).noteeee ?? [];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 0),
          child: ListView.builder(
            itemCount: note.length,
            itemBuilder: (context, n) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: CustomCard(note: note[n]),
              );
            },
          ),
        );
      },
    );
  }
}
