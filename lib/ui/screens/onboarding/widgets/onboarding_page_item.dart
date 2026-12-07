import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_style.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/models/onboarding_model.dart';
import '../providers/app_locale_provider.dart';

class OnboardingPageItem extends StatelessWidget {
  final OnboardingModel model;
  final bool isDark;
  final bool isEnglish;
  final bool isDarkTheme;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<bool> onThemeChanged;

  const OnboardingPageItem({
    super.key,
    required this.model,
    required this.isDark,
    required this.isEnglish,
    required this.isDarkTheme,
    required this.onLanguageChanged,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Image.asset(
              model.image,
              height: context.height * 0.35,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 30),
          Text(
            model.title,
            style: isDark ? AppStyles.semi20White : AppStyles.semi20Black,
          ),
          const SizedBox(height: 15),
          Text(
            model.description,
            style: AppStyles.regular14Grey,
          ),
          const SizedBox(height: 20),
          if (model.isFirstPage) ...[
            _buildLanguageSection(context, isDark),
            const SizedBox(height: 15),
            _buildThemeSection(context, isDark),
          ],
        ],
      ),
    );
  }

  Widget _buildLanguageSection(BuildContext context, bool isDark) {

    final localeProvider = Provider.of<AppLocaleProvider>(context);
    bool isArabic = localeProvider.appLocale.languageCode == 'ar';

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          AppLocalizations.of(context)!.language,
          style: isDark ? AppStyles.semi20White : AppStyles.semi20Black,
        ),
        Row(
          children: [
            _buildCustomToggleChip(
              text: AppLocalizations.of(context)!.english,
              isSelected: !isArabic,
              onTap: () {
                localeProvider.changeLanguage('en');
              },
              isDark: isDark,
            ),
            const SizedBox(width: 10),
            _buildCustomToggleChip(
              text: AppLocalizations.of(context)!.arabic,
              isSelected: isArabic,
              onTap: () {
                localeProvider.changeLanguage('ar');
              },
              isDark: isDark,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildThemeSection(BuildContext context, bool isDark) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          AppLocalizations.of(context)!.theme,
          style: isDark ? AppStyles.semi20White : AppStyles.semi20Black,
        ),
        Row(
          children: [
            _buildIconToggleChip(
              icon: Icons.wb_sunny_outlined,
              isSelected: !isDarkTheme,
              onTap: () => onThemeChanged(false),
              isDark: isDark,
            ),
            const SizedBox(width: 10),
            _buildIconToggleChip(
              icon: Icons.nightlight_round,
              isSelected: isDarkTheme,
              onTap: () => onThemeChanged(true),
              isDark: isDark,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCustomToggleChip({
    required String text,
    required bool isSelected,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.mainLightColor
              : (isDark ? AppColors.darkInputColor : Colors.transparent),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.mainLightColor,
            width: 1.5,
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? Colors.white : (isDark ? Colors.white : AppColors.mainLightColor),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildIconToggleChip({
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.mainLightColor
              : (isDark ? AppColors.darkInputColor : Colors.transparent),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.mainLightColor,
            width: 1.5,
          ),
        ),
        child: Icon(
          icon,
          color: isSelected ? Colors.white : (isDark ? Colors.white : AppColors.mainLightColor),
          size: 22,
        ),
      ),
    );
  }
}