import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/model/category_model.dart';
import 'package:evently_app/ui/screens/home/tabs/home/widget/events_list_section.dart';
import 'package:evently_app/ui/screens/home/tabs/home/widget/header_section.dart';
import 'package:flutter/material.dart';

import 'widget/events_section.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  int selectedIndex = 0;
  List<Category> categoriesList = Category.getAllCategories();

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.03,
        vertical: height * 0.02,
      ),
      child: Column(
        spacing: height * 0.02,
        children: [
          HeaderSection(),
          EventsSection(
            categoriesList: categoriesList,
            selectedIndex: selectedIndex,
            onCategorySelected: (index) {
              setState(() {
                selectedIndex = index;
              });
            },
          ),
          EventsListSection(
            selectedCategoryName: categoriesList[selectedIndex].nameEn,
          ),
        ],
      ),
    );
  }
}