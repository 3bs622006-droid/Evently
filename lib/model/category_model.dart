import 'package:evently_app/core/utils/app_assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Category {
  int id;
  String nameAr;
  String nameEn;
  String imageLight;
  String imageDark;
  IconData icon;

  Category({required this.id, required this.nameAr,
    required this.nameEn, required this.imageLight,
    required this.imageDark, required this.icon});

  static List<Category> getAllCategories() {
    return [
      Category(
          id: 0,
          nameAr: 'الكل',
          nameEn: 'All',
          imageLight: '',
          imageDark: '',
          icon: Icons.grid_view_outlined
      ),
      Category
        (id: 1,
          nameAr: 'الرياضة',
          nameEn: 'sport',
          imageLight: AppAssets.sport,
          imageDark: AppAssets.sportDark,
          icon: Icons.directions_bike_outlined
      ),
      Category
        (id: 2,
          nameAr: 'عيد الميلاد',
          nameEn: 'Birthday',
          imageLight: AppAssets.birthday,
          imageDark: AppAssets.birthdayDark,
          icon: Icons.cake_outlined
      ),
      Category
        (id: 3,
          nameAr: 'اجتماع',
          nameEn: 'Meeting',
          imageLight: AppAssets.meeting,
          imageDark: AppAssets.meetingDark,
          icon: Icons.laptop_mac
      ),
      Category
        (id: 4,
          nameAr: 'المعرض',
          nameEn: 'Exhibition',
          imageLight: AppAssets.exhibition,
          imageDark: AppAssets.exhibitionDark,
          icon: Icons.menu_book_rounded
      ),
      Category
        (id: 5,
          nameAr: 'نادي الكتاب',
          nameEn: 'Book Club',
          imageLight: AppAssets.bookClub,
          imageDark: AppAssets.bookClubDark,
          icon: Icons.bookmark_border_outlined
      )
    ];
  }
  static List<Category> getCategories() => getAllCategories().sublist(1);

  String getCategoryName(String languageCode)
  => languageCode == 'ar' ? nameAr: nameEn;

  String getCategoryImage(bool isDark)
  => isDark ? imageDark: imageLight;
}