// import 'package:device_preview/device_preview.dart';
// import 'package:device_preview/device_preview.dart';
import 'package:egyptus/auth/login_page.dart';
import 'package:egyptus/auth/sign_up_page.dart';
import 'package:egyptus/auth/splash_view.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/core/utliz/museum_model_with_hive.dart';
import 'package:egyptus/features/about_us/view/about_us.dart';
import 'package:egyptus/features/ancintTimes/views/widets/anicent_times.dart';
import 'package:egyptus/features/artificats/view/artificats_page.dart';

import 'package:egyptus/features/chat/manger/chat_cubit.dart';
import 'package:egyptus/features/chat/view/chat_boot_view.dart';
import 'package:egyptus/features/dashboard/manger/cubit/get_booked_data_cubit.dart';
import 'package:egyptus/features/dashboard/presentation/view/user_page.dart';
import 'package:egyptus/features/event/manger/book_event_cubit.dart';
import 'package:egyptus/features/event/view/event_page.dart';
import 'package:egyptus/features/guide/presention/manger/cubit/book_guide_cubit.dart';
import 'package:egyptus/features/guide/presention/view/guid_page.dart';
import 'package:egyptus/features/guide/presention/view/guide_papge_component.dart';
import 'package:egyptus/features/home_view/presentation/views/favorite_page.dart';
import 'package:egyptus/features/home_view/presentation/views/home_view.dart';
import 'package:egyptus/features/home_view/presentation/views/our_services.dart';
import 'package:egyptus/features/hotel/data/model/hotel_model.dart';
// import 'package:egyptus/features/hotel/data/model/hotel_model.dart';
import 'package:egyptus/features/hotel/preserntation/manger/cubit/hotel_cubit.dart';
import 'package:egyptus/features/hotel/preserntation/view/hotel_page.dart';
import 'package:egyptus/features/hotel/preserntation/view/widget/hotel_model_with_hive.dart';
import 'package:egyptus/features/legends/view/legend_page.dart';
import 'package:egyptus/features/musuim/data/musum_model.dart';
import 'package:egyptus/features/musuim/manger/favorite_cubit.dart';
import 'package:egyptus/features/musuim/view/musume_page.dart';

import 'package:egyptus/features/news/presentation/view/news_page.dart';
import 'package:egyptus/features/transportaion/presentaion/manger/book_transportation_cubit.dart';
import 'package:egyptus/features/transportaion/presentaion/manger/transportation_cubit.dart';
import 'package:egyptus/features/transportaion/presentaion/view/splash_transportion_page.dart';
import 'package:egyptus/features/transportaion/presentaion/view/transportation_page.dart';
import 'package:egyptus/features/trips/presentation/manger/cubit/tripe_cubit.dart';
import 'package:egyptus/features/trips/presentation/view/trips_page.dart';
import 'package:egyptus/features/userProfile/presentation/view/user_profile.dart';
import 'package:egyptus/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/adapters.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await Hive.initFlutter();
  Hive.registerAdapter(MuseumModelWithHive());
  Hive.registerAdapter(HotelModelWithHive());
  await Hive.openBox(Constant.boxName);
  await Hive.openBox<HotelModel>(Constant.favHotel);
  await Hive.openBox<MusumModel>(Constant.favMusuem);
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool flage = false;
  void togle() => flage = !flage;
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => TransportationCubit()..getAllData(),
          ),
          BlocProvider(
            create: (context) => GetBookedDataCubit(),
          ),
          BlocProvider(create: (context) => BookGuideCubit()),
          BlocProvider(create: (context) => HotelCubit()..getHotelData()),
          BlocProvider(create: (context) => BookTransportationCubit()),
          BlocProvider(create: (context) => TripeCubit()),
          BlocProvider(create: (context) => BookEventCubit()),
          BlocProvider(create: (context) => FavoritCubit()),
          BlocProvider(create: (context) => ChatCubit()),
        ],
        child: GetMaterialApp(routes: {
          TransportationPage.id: (context) => TransportationPage(),
          LoginPage.id: (context) => LoginPage(),
          GuidePapgeComponent.id: (context) => GuidePapgeComponent(),
          SignUpPage.id: (context) => SignUpPage(),
          SplashTransportionPage.id: (context) => SplashTransportionPage(),
          NewsPage.id: (context) => NewsPage(),
          SplashView.id: (context) => SplashView(),
          MusumePage.id: (context) => MusumePage(),
          HomeView.id: (context) => HomeView(),
          FavoritePage.id: (context) => FavoritePage(),
          GuidPage.id: (context) => GuidPage(),
          UserPage.id: (context) => UserPage(),
          TripsPage.id: (context) => TripsPage(),
          OurServices.id: (context) => OurServices(),
          AboutUs.id: (context) => AboutUs(),
          AnicentTimes.id: (context) => AnicentTimes(),
          UserProfile.id: (context) => UserProfile(),
          HotelPage.id: (context) => HotelPage(),
          EventPage.id: (context) => EventPage(),
          ChatBootView.id: (context) => ChatBootView(),
          ArtificatsPage.id: (context) => ArtificatsPage(),
          LegendPage.id: (context) => LegendPage(),
        }, debugShowCheckedModeBanner: false, home: SignUpPage()));
  }
}
