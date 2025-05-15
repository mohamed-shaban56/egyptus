import 'package:egyptus/features/guide/presention/manger/cubit/guide_cubit.dart';
import 'package:egyptus/features/guide/presention/manger/cubit/guide_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'guide_listview_item.dart';

class Guidlistview extends StatelessWidget {
  const Guidlistview({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GuideCubit, GuideState>(
      listener: (context, state) {
        if (state is GuideStateFailure) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.errorMessege)));
        }
      },
      builder: (context, state) {
        if (state is GuideStateSuccess) {
          return GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: state.guideData.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  childAspectRatio: .7,
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10),
              itemBuilder: (context, index) => Guidelistviewitem(
                    guideModel: state.guideData[index],
                  ));
        }
        return Center(
          child: CircularProgressIndicator(),
        );
      },
    );
  }
}
