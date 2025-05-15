import 'dart:developer';

import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/hotel/preserntation/view/widget/build_outline_inputBorder.dart';
import 'package:egyptus/features/transportaion/data/services/type_transportation_model.dart';
import 'package:egyptus/features/transportaion/presentaion/manger/transport_type__for_book_state.dart';
import 'package:egyptus/features/transportaion/presentaion/manger/transport_type_for_book.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class BuildTextformFild extends StatefulWidget {
  const BuildTextformFild(
      {super.key, required this.title, this.id = 0, this.controller});
  final String title;
  final int id;
  final TextEditingController? controller;
  @override
  State<BuildTextformFild> createState() => _BuildTextformFildState();
}

class _BuildTextformFildState extends State<BuildTextformFild> {
  String startDate = "start date";
  String endDate = "end date";
  String? selectedCategory;
  String? selectedGovernment;
  String? selectedType;
  List<TypeTransportationModel> temp = [];
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextFormField(
          readOnly: true,
          controller: widget.controller,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'this fild is reguired';
            }
            return null;
          },
          decoration: InputDecoration(
              filled: true,
              fillColor: Color(0xffD9D9D9),
              hintText: widget.title,
              hintStyle: GoogleFonts.montserrat(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Colors.black),
              border: buildOutlineInputBorder(),
              enabledBorder: buildOutlineInputBorder(),
              focusedBorder: buildOutlineInputBorder(),
              suffixIcon: widget.id == 1 || widget.id == 2
                  ? IconButton(
                      onPressed: () async {
                        DateTime? selectedDate = await showDatePicker(
                            context: context,
                            firstDate: DateTime(2025),
                            lastDate: DateTime(2026));

                        if (selectedDate != null) {
                          widget.controller!.text =
                              selectedDate.toIso8601String().substring(0, 10);
                        }
                      },
                      icon: Icon(Icons.calendar_today))
                  : widget.id == 3
                      ? DropdownButtonFormField<String>(
                          isDense: true,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Color(0xffD9D9D9),
                            hintText: widget.title,
                            hintStyle: GoogleFonts.montserrat(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: Colors.black),
                            border: buildOutlineInputBorder(),
                            enabledBorder: buildOutlineInputBorder(),
                            focusedBorder: buildOutlineInputBorder(),
                          ),
                          borderRadius: BorderRadius.circular(8),
                          icon: Icon(
                            Icons.keyboard_arrow_down,
                            size: 27,
                          ),
                          value: selectedGovernment,
                          items: egyptGovernorates
                              .map((e) => DropdownMenuItem<String>(
                                  value: e,
                                  child:
                                      Text(e, style: TextStyle(fontSize: 14))))
                              .toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                selectedGovernment = value;
                                widget.controller!.text = value;
                              });
                            }
                          },
                        )
                      : widget.id == 5
                          ? DropdownButtonFormField<String>(
                              borderRadius: BorderRadius.circular(8),
                              icon: Icon(
                                Icons.keyboard_arrow_down,
                                size: 27,
                              ),
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: Color(0xffD9D9D9),
                                hintText: widget.title,
                                hintStyle: GoogleFonts.montserrat(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black),
                                border: buildOutlineInputBorder(),
                                enabledBorder: buildOutlineInputBorder(),
                                focusedBorder: buildOutlineInputBorder(),
                              ),
                              value: selectedCategory,
                              items: transportCategory
                                  .map((e) => DropdownMenuItem(
                                      value: e,
                                      child: Text(e,
                                          style: AppStyles.poppinsMedum20)))
                                  .toList(),
                              onChanged: (value) {
                                setState(() {
                                  selectedCategory = value;

                                  if (value != null) {
                                    widget.controller!.text = value;
                                  }
                                });
                                log(widget.controller!.text);
                                BlocProvider.of<TransportTypeForBookCubit>(
                                        context)
                                    .getApproprateList(
                                        category:
                                            widget.controller!.text.isNotEmpty
                                                ? widget.controller!.text
                                                : '');
                              },
                            )
                          : widget.id == 6
                              ? BlocBuilder<TransportTypeForBookCubit,
                                  TransportTypeForBookState>(
                                  builder: (context, state) {
                                    if (state is TransportTypeForBookSuccess) {
                                      temp = state.data;
                                      bool selectExist = temp
                                          .any((e) => e.name == selectedType);
                                      if (!selectExist) {
                                        selectedType = null;
                                      }
                                      return DropdownButtonFormField<String>(
                                        borderRadius: BorderRadius.circular(8),
                                        icon: Icon(
                                          Icons.keyboard_arrow_down,
                                          size: 27,
                                        ),
                                        decoration: InputDecoration(
                                          filled: true,
                                          fillColor: Color(0xffD9D9D9),
                                          hintText: widget.title,
                                          hintStyle: GoogleFonts.montserrat(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w400,
                                              color: Colors.black),
                                          border: buildOutlineInputBorder(),
                                          enabledBorder:
                                              buildOutlineInputBorder(),
                                          focusedBorder:
                                              buildOutlineInputBorder(),
                                        ),
                                        value: selectedType,
                                        items: temp.map((value) {
                                          return DropdownMenuItem<String>(
                                            value: value.name,
                                            child: Text(value.name),
                                          );
                                        }).toList(),
                                        onChanged: (typeData) {
                                          setState(() {
                                            selectedType = typeData;

                                            final selectedModel =
                                                temp.firstWhere((element) =>
                                                    element.name == typeData);

                                            widget.controller!.text =
                                                selectedModel.id.toString();
                                          });
                                          log(widget.controller!.text);
                                        },
                                      );
                                    }
                                    return SizedBox.shrink();
                                  },
                                )
                              : SizedBox.shrink())),
    );
  }
}

List<String> transportCategory = ['Car', 'Scoter', 'Bycicle'];
List<String> carCategory = ['Car', 'BMW', 'Toyota', 'Tesla'];
List<String> scoterCategory = ['Vespa', 'Yamaha'];
List<String> bycicleCategory = ['Giant', 'Trek', 'Bianchi'];
List<String> egyptGovernorates = [
  'Cairo',
  'Giza',
  'Alexandria',
  'Dakahlia',
  'Red Sea',
  'Beheira',
  'Fayoum',
  'Gharbia',
  'Ismailia',
  'Menofia',
  'Minya',
  'Qalyubia',
  'New Valley',
  'Suez',
  'Aswan',
  'Asyut',
  'Beni Suef',
  'Port Said',
  'Damietta',
  'Kafr El Sheikh',
  'Luxor',
  'Matrouh',
  'Qena',
  'North Sinai',
  'South Sinai',
  'Sohag',
  'Sharqia',
  '6th of October',
  'Helwan',
  'New Urban Communities'
];
