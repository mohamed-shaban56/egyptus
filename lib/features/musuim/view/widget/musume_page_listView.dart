import 'package:egyptus/features/musuim/manger/cubit/musum_cubit.dart';
import 'package:egyptus/features/musuim/manger/cubit/musum_state.dart';
import 'package:egyptus/features/musuim/view/widget/musum_page_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MusumePageListView extends StatelessWidget {
  const MusumePageListView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MusumCubit, MusumState>(
      listener: (context, state) {
        if (state is MusumStateFulure) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.errorMessege)));
        }
      },
      builder: (context, state) {
        if (state is MusumStateSuccess) {
          return Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 1,
                  crossAxisSpacing: 0,
                  mainAxisSpacing: 2,
                  childAspectRatio: 200 / 75),
              itemCount: state.musum.length,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: MusumPageItem(
                  musumModel: state.musum[index],
                ),
              ),
            ),
          );
        }
        return Center(
          child: CircularProgressIndicator(),
        );
      },
    );
  }
}

// List<String> gavernarote = [
//   'Alexand',
//   'Cairo',
//   'Cairo',
//   'Cairo',
//   'Luxor',
//   'Aswan',
//   'Suez',
//   'Red See',
//   'Cairo',
//   'Alexand',
//   'Suez',
//   'Cairo',
//   'Cairo',
//   'Cairo',
//   'Cairo',
//   'Asswan',
//   'Giza',
//   'Cairo',
//   'Cairo',
//   'South si..',
//   'Kafr el sh.',
//   'Cairo'
// ];
