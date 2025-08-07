import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:egyptus/features/chat/view/chat_boot_view.dart';
import 'package:egyptus/features/home_view/presentation/views/favorite_page.dart';
import 'package:egyptus/features/home_view/presentation/widgets/curved_navigation_bar_item.dart';
import 'package:egyptus/features/news/presentation/view/news_page.dart';
import 'package:egyptus/features/userProfile/presentation/view/user_profile.dart';
import 'package:flutter/material.dart';

class BuidCurvedNaviagationBar extends StatelessWidget {
  const BuidCurvedNaviagationBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: CurvedNavigationBar(
        backgroundColor: Color(0xFFEEEEEE),
        items: [
          CurvedNavigationItem(
            title: 'Home',
            icon: Icons.home,
          ),
          CurvedNavigationItem(
            title: 'News',
            icon: Icons.newspaper,
          ),
          CurvedNavigationItem(
            title: 'Favorite',
            icon: Icons.favorite,
          ),
          CurvedNavigationItem(
            title: 'Account',
            icon: Icons.person,
          ),
          CurvedNavigationItem(
            title: 'Chating',
            icon: Icons.chat,
          )
        ],
        onTap: (index) {
          if (index == 4) {
            Navigator.pushNamed(context, ChatBootView.id);
          } else if (index == 3) {
            Navigator.pushNamed(context, UserProfile.id);
          } else if (index == 1) {
            Navigator.pushNamed(context, NewsPage.id);
          } else if (index == 2) {
            Navigator.pushNamed(context, FavoritePage.id);
          }
        },
      ),
    );
  }
}
