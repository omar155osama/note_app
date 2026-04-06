import 'package:flutter/material.dart';
import 'package:note_app/constant.dart';
import 'package:note_app/models/models.dart';
import 'package:note_app/View/widget/colors_listview.dart';

class EditColrsListView extends StatefulWidget {
  const EditColrsListView({super.key, required this.note});
  final NoteModel note;
  @override
  State<EditColrsListView> createState() => _EditColrsListViewState();
}

class _EditColrsListViewState extends State<EditColrsListView> {
  late int currentindex;

  @override
  void initState() {
    currentindex = kColors.indexOf(Color(widget.note.color));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ListView.builder(
          itemCount: kColors.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, n) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    currentindex = n;
                    widget.note.color = kColors[n].toARGB32();
                  });
                },
                child: ColorItem(
                  isactive: currentindex == n,
                  color: kColors[n],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
