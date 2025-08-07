import 'package:egyptus/features/trips/presentation/manger/cubit/add_review_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';

class AddComentComponent extends StatefulWidget {
  const AddComentComponent({super.key, required this.id});
  final num id;
  @override
  State<AddComentComponent> createState() => _AddComentComponentState();
}

class _AddComentComponentState extends State<AddComentComponent> {
  bool star1 = false;
  bool star2 = false;
  bool star3 = false;
  bool star4 = false;
  double number = 0;
  String data = '';
  TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TextField(
          controller: controller,
          onSubmitted: (value) {
            setState(() {
              data = value;
            });
          },
          decoration: InputDecoration(
              hintText: 'add comment',
              border: OutlineInputBorder(),
              suffixIcon: IconButton(
                  onPressed: () {
                    BlocProvider.of<AddReviewCubit>(context).addReviewFunction(
                        comment: data,
                        rate: number.toString(),
                        tripId: widget.id.toString());
                    controller.clear();
                  },
                  icon: Icon(Icons.send))),
        ),
        Row(
          children: [
            IconButton(
                onPressed: () {
                  setState(() {
                    star1 = !star1;
                  });
                  if (star1) {
                    setState(() {
                      number++;
                    });
                  } else {
                    setState(() {
                      number--;
                    });
                  }
                },
                icon: star1
                    ? Icon(
                        Icons.star,
                        color: Colors.limeAccent,
                      )
                    : Icon(
                        FontAwesomeIcons.star,
                        color: Colors.black,
                      )),
            SizedBox(
              width: 4,
            ),
            IconButton(
                onPressed: () {
                  setState(() {
                    star2 = !star2;
                  });
                  if (star2) {
                    setState(() {
                      number++;
                    });
                  } else {
                    setState(() {
                      number--;
                    });
                  }
                },
                icon: star2
                    ? Icon(
                        Icons.star,
                        color: Colors.limeAccent,
                      )
                    : Icon(
                        FontAwesomeIcons.star,
                        color: Colors.black,
                      )),
            SizedBox(
              width: 4,
            ),
            IconButton(
                onPressed: () {
                  setState(() {
                    star3 = !star3;
                  });
                  if (star3) {
                    setState(() {
                      number++;
                    });
                  } else {
                    setState(() {
                      number--;
                    });
                  }
                },
                icon: star3
                    ? Icon(
                        Icons.star,
                        color: Colors.limeAccent,
                      )
                    : Icon(
                        FontAwesomeIcons.star,
                        color: Colors.black,
                      )),
            SizedBox(
              width: 4,
            ),
            IconButton(
                onPressed: () {
                  setState(() {
                    star4 = !star4;
                  });
                  if (star4) {
                    setState(() {
                      number++;
                    });
                  } else {
                    setState(() {
                      number--;
                    });
                  }
                },
                icon: star4
                    ? Icon(
                        Icons.star,
                        color: Colors.limeAccent,
                      )
                    : Icon(
                        FontAwesomeIcons.star,
                        color: Colors.black,
                      )),
            SizedBox(
              width: 4,
            ),
          ],
        )
      ],
    );
  }
}
