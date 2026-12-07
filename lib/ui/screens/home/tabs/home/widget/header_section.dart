import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/main.dart';
import 'package:evently_app/ui/screens/onboarding/providers/app_locale_provider.dart';
import 'package:evently_app/ui/screens/onboarding/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    final userProvider = Provider.of<UserProvider>(context);
    final localeProvider = Provider.of<AppLocaleProvider>(context);
    bool isArabic = localeProvider.appLocale.languageCode == 'ar';
    var height = context.height;
    var width = context.width;

    return Row(
      children: [
        Expanded(
          child: Column(
            spacing: height * 0.01,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppLocalizations.of(context)!.welcomeBack,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              Text(
                userProvider.currentUser?.name ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.headlineLarge,
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () {
            MyApp.of(context)?.changeTheme(
              isDark ? ThemeMode.light : ThemeMode.dark,
            );
          },
          icon: Icon(
            isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
            color: Theme.of(context).primaryColor,
            size: 30,
          ),
        ),
        InkWell(
          onTap: () {
            localeProvider.changeLanguage(isArabic ? 'en' : 'ar');
          },
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.02,
              vertical: height * 0.007,
            ),
            margin: EdgeInsetsDirectional.only(
              start: width * 0.01,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Theme.of(context).primaryColor,
            ),
            child: Text(
              Localizations.localeOf(context).languageCode.toUpperCase(),
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}