import 'package:egyptus/core/style.dart';
import 'package:egyptus/features/ancintTimes/manger/cubit/ancinent_time_cubit.dart';
import 'package:egyptus/features/ancintTimes/manger/cubit/ancinent_time_state.dart';
import 'package:egyptus/features/ancintTimes/views/widets/anicent_time_implement.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AnicentTimes extends StatelessWidget {
  const AnicentTimes({super.key});
  static const id = 'AnicentTimes';
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AncinentTimeCubit()..getAncinentTimeData(),
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back,
                color: Colors.white,
              )),
        ),
        backgroundColor: Color(0xFF020032),
        body: Column(
          children: [
            SizedBox(
              height: 40,
            ),
            Text(
              'Ancient Times',
              style: Style.inknutAntiquaFont.copyWith(fontSize: 32),
            ),
            SizedBox(
              height: 40,
            ),
            BlocConsumer<AncinentTimeCubit, AncinentTimeState>(
              listener: (context, state) {
                if (state is AncinentTimeStateFailure) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(state.errorMessege)));
                }
              },
              builder: (context, state) {
                if (state is AncinentTimeStateSuccess) {
                  return Expanded(
                    child: ListView.builder(
                      itemCount: state.ancientTime.length,
                      itemBuilder: (context, index) => AnicentTimeImplement(
                        isfirst: index == 0,
                        ancientTimeModel: state.ancientTime[index],
                      ),
                    ),
                  );
                }
                return Center(
                  child: CircularProgressIndicator(),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
