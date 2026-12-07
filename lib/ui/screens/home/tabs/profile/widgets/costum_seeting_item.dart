import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_style.dart';
import 'package:flutter/material.dart';

class CustomSettingItem extends StatelessWidget {
  final String title;
  final Widget trailing;
  final VoidCallback onTap;
  final Color? textColor;

  const CustomSettingItem({
    super.key,
    required this.title,
    required this.trailing,
    required this.onTap,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 62,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkInputColor : AppColors.whiteColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? AppColors.mainLightColor : AppColors.strokeWhiteColor,
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: textColor != null
                  ? AppStyles.medium18Black.copyWith(color: textColor)
                  : (isDark ? AppStyles.semi20White : AppStyles.medium20BlackColor),
            ),
            trailing,
          ],
        ),
      ),
    );
  }
}