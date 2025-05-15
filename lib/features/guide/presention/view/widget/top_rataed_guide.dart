import 'package:egyptus/features/guide/presention/manger/cubit/top_rated_cubit.dart';
import 'package:egyptus/features/guide/presention/manger/cubit/top_rated_state.dart';
import 'package:egyptus/features/guide/presention/view/widget/top_rated_guide_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TopRatedGuide extends StatelessWidget {
  const TopRatedGuide({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TopRatedCubit()..getMaxRateGuideData(),
      child: BlocBuilder<TopRatedCubit, TopRatedState>(
        builder: (context, state) {
          if (state is TopRatedStateSuccess) {
            if (state.guideData.length < 3) {
              return Center(child: Text("مش كفاية مرشدين لعرض الأفضل 😅"));
            }
            return Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  right: 0,
                  child: TopRatedGuidePage(
                    guideModel: state.guideData[0],
                  ),
                ),
                Positioned(
                  bottom: 100,
                  left: MediaQuery.sizeOf(context).width / 3.6,
                  child: TopRatedGuidePage(
                    guideModel: state.guideData[1],
                  ),
                ),
                Positioned(
                  left: 0,
                  child: TopRatedGuidePage(
                    guideModel: state.guideData[2],
                  ),
                ),
              ],
            );
          }
          return Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
    );
  }
}
