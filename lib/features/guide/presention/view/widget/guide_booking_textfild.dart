import 'package:flutter/material.dart';

class GuideBookingTextfild extends StatefulWidget {
  GuideBookingTextfild(
      {super.key,
      required this.hinttext,
      this.onSaved,
      required this.id,
      required this.controller});
  final String hinttext;
  final Function(String?)? onSaved;
  final int id;
  final TextEditingController controller;
  @override
  State<GuideBookingTextfild> createState() => _GuideBookingTextfildState();
}

class _GuideBookingTextfildState extends State<GuideBookingTextfild> {
  DateTime? startDate, endDate;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          controller: widget.controller,
          onSaved: widget.onSaved,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'this fild is required';
            }
            return null;
          },
          decoration: InputDecoration(
            hintText: widget.hinttext,
            suffixIcon: IconButton(
                onPressed: () async {
                  DateTime? selectedtime = await showDatePicker(
                      context: context,
                      firstDate: DateTime(2025),
                      lastDate: DateTime(2026));

                  if (selectedtime != null) {
                    widget.controller.text =
                        selectedtime.toIso8601String().substring(0, 10);
                  }
                },
                icon: Icon(Icons.calendar_month)),
            border: BuildoutLineinputBorder(),
            focusedBorder: BuildoutLineinputBorder(),
            enabledBorder: BuildoutLineinputBorder(),
          ),
        ),
        SizedBox(
          height: 10,
        )
      ],
    );
  }

  OutlineInputBorder BuildoutLineinputBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
    );
  }
}
