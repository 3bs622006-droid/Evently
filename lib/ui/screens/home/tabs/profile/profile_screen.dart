import 'package:evently_app/core/utils/app_assets.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_routes.dart';
import 'package:evently_app/core/utils/app_style.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/main.dart';
import 'package:evently_app/ui/screens/onboarding/providers/app_locale_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';
import '../../../onboarding/providers/user_provider.dart';
import 'widgets/costum_seeting_item.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    final localeProvider = Provider.of<AppLocaleProvider>(context);
    final userProvider = Provider.of<UserProvider>(context);
    bool isArabic = localeProvider.appLocale.languageCode == 'ar';

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // (Avatar + Name + Email)
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.mainLightColor,
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          AppAssets.profilePic,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      userProvider.currentUser?.name ?? '',
                      style: isDark
                          ? AppStyles.profileNameDark
                          : AppStyles.profileNameLight,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      userProvider.currentUser?.email ?? '',
                      style: AppStyles.regular14Grey,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              // Dark mode
              CustomSettingItem(
                title: AppLocalizations.of(context)!.darkMode,
                trailing: Switch(
                  value: isDark,
                  activeThumbColor: AppColors.whiteColor,
                  activeTrackColor: AppColors.mainDarkColor,
                  inactiveThumbColor: AppColors.whiteColor,
                  inactiveTrackColor: AppColors.lightGreyColor,
                  onChanged: (val) {
                    MyApp.of(context)
                        ?.changeTheme(val ? ThemeMode.dark : ThemeMode.light);
                  },
                ),
                onTap: () {
                  MyApp.of(context)
                      ?.changeTheme(!isDark ? ThemeMode.dark : ThemeMode.light);
                },
              ),
              const SizedBox(height: 16),
              // Language
              CustomSettingItem(
                title: AppLocalizations.of(context)!.language,
                trailing: Row(
                  children: [
                    Text(
                      isArabic ? "العربية" : "English",
                      style: AppStyles.regular14Grey,
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 16,
                      color: isDark
                          ? AppColors.mainDarkColor
                          : AppColors.mainLightColor,
                    ),
                  ],
                ),
                onTap: () {
                  localeProvider.changeLanguage(isArabic ? 'en' : 'ar');
                },
              ),
              const SizedBox(height: 16),
              // Logout
              CustomSettingItem(
                title: AppLocalizations.of(context)!.logout,
                textColor: Colors.red,
                trailing: const Icon(
                  Icons.logout_rounded,
                  color: Colors.red,
                ),
                onTap: () async {
                  try {
                    await GoogleSignIn.instance.signOut();
                  } catch (_) {}
                  await FirebaseAuth.instance.signOut();
                  if (!context.mounted) return;
                  Navigator.of(context).pushNamedAndRemoveUntil(
                    AppRoutes.loginRouteName,
                        (route) => false,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}