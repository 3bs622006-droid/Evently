import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_routes.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/ui/screens/home/tabs/favorite/favorite_tab.dart';
import 'package:evently_app/ui/screens/home/tabs/home/home_tab.dart';
import 'package:evently_app/ui/screens/home/tabs/profile/profile_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget{
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  List <Widget> tabsList = [
    HomeTab(),FavoriteTab(),ProfileScreen()
  ];

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index){
          selectedIndex = index;
          setState(() {

          });
        },
        items: [
          _bottomNavigationBarItem(
              selectedIcon: Icon(Icons.home_rounded),
              unSelectedIcon: Icon(Icons.home_outlined),
              isSelected: selectedIndex == 0,
              label: AppLocalizations.of(context)!.home),

          _bottomNavigationBarItem(
              selectedIcon: Icon(Icons.favorite),
              unSelectedIcon: Icon(Icons.favorite_border_outlined),
              isSelected: selectedIndex == 1,
              label: AppLocalizations.of(context)!.favorite),

          _bottomNavigationBarItem(
              selectedIcon: Icon(Icons.person),
              unSelectedIcon: Icon(Icons.person_2_outlined),
              isSelected: selectedIndex == 2,
              label: AppLocalizations.of(context)!.profile)
        ],
      ),
      body: SafeArea(child: tabsList[selectedIndex]),
      floatingActionButton: FloatingActionButton(
          onPressed: (){
            Navigator.of(context).pushNamed(AppRoutes.addEventRouteName);
          },
          child: Icon(Icons.add,
            color: AppColors.whiteColor,size: 25,),
          ),
    );
  }

  BottomNavigationBarItem _bottomNavigationBarItem(
  {required Widget selectedIcon, required Widget unSelectedIcon,
    required bool isSelected, required String label}
      ){
    return BottomNavigationBarItem(
        icon: isSelected ? selectedIcon : unSelectedIcon,
        label: label
    );
  }
}