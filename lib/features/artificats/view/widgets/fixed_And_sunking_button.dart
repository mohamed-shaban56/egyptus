import 'package:egyptus/features/artificats/manger/artificatc_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'custom_contianer_artificats.dart';

class FixedAndSunkingButton extends StatefulWidget {
  const FixedAndSunkingButton({
    super.key,
  });

  @override
  State<FixedAndSunkingButton> createState() => _FixedAndSunkingButtonState();
}

class _FixedAndSunkingButtonState extends State<FixedAndSunkingButton> {
  bool fixedFlage = false;
  bool sunkingFlage = false;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Spacer(),
        CustomContainerArtificats(
          onTap: () {
            BlocProvider.of<ArtificatsCubit>(context).getFixedArtificatsData();

            setState(() {
              fixedFlage = true;
              sunkingFlage = false;
            });
          },
          title: 'Fixed',
          color: Color(0xff020032),
          fontColor: Color(0xffEBD778),
          flage: fixedFlage,
          nameOfButton: 'fixed',
        ),
        Spacer(),
        CustomContainerArtificats(
          onTap: () {
            BlocProvider.of<ArtificatsCubit>(context)
                .getSunkingArtificatsData();
            setState(() {
              sunkingFlage = true;
              fixedFlage = false;
            });
          },
          title: 'Sunken',
          color: Color(0xffEBD778),
          fontColor: Color(0xff020032),
          flage: sunkingFlage,
          nameOfButton: 'sunking',
        ),
        Spacer(),
      ],
    );
  }
}
