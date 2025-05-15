import 'package:egyptus/features/artificats/manger/artificatc_cubit.dart';
import 'package:egyptus/features/artificats/manger/artificats_state.dart';
import 'package:egyptus/features/artificats/view/widgets/active_and_unactive_artificat_places.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ArtifcatPlacesListview extends StatefulWidget {
  const ArtifcatPlacesListview({super.key});

  @override
  State<ArtifcatPlacesListview> createState() => _ArtifcatPlacesListviewState();
}

class _ArtifcatPlacesListviewState extends State<ArtifcatPlacesListview> {
  int selectIndex = -1;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ArtificatsCubit, ArtificatsState>(
      listener: (context, state) {
        if (state is ArtificatsStateFulure) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.errorMessege)));
        }
      },
      builder: (context, state) {
        if (state is ArtificatsStateSuccess) {
          // log('artifictsLength${state.artificatsData.length}');
          return ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: state.artificatsData.length,
              itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectIndex = index;
                        });
                      },
                      child: AnimatedContainer(
                        duration: Duration(seconds: 2),
                        //مش حاطط طول هنا لانه بيهندل النقطه دي مع ال child
                        child: ActiveAndUnactiveArtificatPlaces(
                          flage: selectIndex == index,
                          artificatsModel: state.artificatsData[index],
                        ),
                      ))));
        }
        return Center(
          child: CircularProgressIndicator(),
        );
      },
    );
  }
}
