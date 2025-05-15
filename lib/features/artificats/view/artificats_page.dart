import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/artificats/manger/artificatc_cubit.dart';
import 'package:egyptus/features/artificats/view/widgets/artifcat_places_listview.dart';
import 'package:egyptus/features/artificats/view/widgets/artificate_search.dart';
import 'package:egyptus/features/artificats/view/widgets/suggest_placess.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'widgets/fixed_And_sunking_button.dart';

class ArtificatsPage extends StatefulWidget {
  const ArtificatsPage({super.key});
  static const id = 'ArtificatsPage';

  @override
  State<ArtificatsPage> createState() => _ArtificatsPageState();
}

class _ArtificatsPageState extends State<ArtificatsPage> {
  bool searchFlage = false;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ArtificatsCubit()..getFixedArtificatsData(),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back)),
          title: Text(
            ' Artifacts',
            style: GoogleFonts.inika(fontSize: 32, color: Constant.mainColor),
          ),
          actions: [
            IconButton(
                onPressed: () {
                  setState(() {
                    searchFlage = !searchFlage;
                  });
                },
                icon: Icon(
                  Icons.search,
                  size: 30,
                ))
          ],
        ),
        body: Column(
          children: [
            SizedBox(
              height: 20,
            ),
            searchFlage ? ArtificateSearch() : SizedBox.shrink(),

            FixedAndSunkingButton(),
            SizedBox(
              height: 40,
            ),
            //عشان الكونتينر يتكيف مع الارتفاعتات المختلفه من نشط وغير نشط
            Expanded(child: ArtifcatPlacesListview()),

            SuggestPlaces(),
            SizedBox(
              height: 50,
            ),
          ],
        ),
      ),
    );
  }
}
