import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/model/category_model.dart';
import 'package:evently_app/ui/screens/home/tabs/widget/category_item.dart';
import 'package:flutter/material.dart';

class EventsSection extends StatelessWidget {
  final List<Category> categoriesList;
  final int selectedIndex;
  final Function(int) onCategorySelected;

  const EventsSection({
    super.key,
    required this.categoriesList,
    required this.selectedIndex,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    var width = context.width;
    return DefaultTabController(
      length: categoriesList.length,
      child: TabBar(
        onTap: onCategorySelected,
        isScrollable: true,
        labelPadding: EdgeInsets.symmetric(horizontal: width * 0.02),
        tabAlignment: TabAlignment.start,
        dividerColor: AppColors.transparentColor,
        indicatorColor: AppColors.transparentColor,
        tabs: categoriesList.map((category) {
          return CategoryItem(
            category: category,
            isSelected: selectedIndex == categoriesList.indexOf(category),
          );
        }).toList(),
      ),
    );
  }
}