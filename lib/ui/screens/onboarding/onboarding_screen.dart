import 'package:evently_app/core/utils/app_style.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/main.dart';
import 'package:evently_app/ui/screens/onboarding/data/models/onboarding_model.dart';
import 'package:flutter/material.dart';
import '../../../core/utils/app_assets.dart';
import '../../../core/utils/app_routes.dart';
import 'widgets/onboarding_action_button.dart';
import 'widgets/onboarding_page_indicator.dart';
import 'widgets/onboarding_page_item.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  bool _isEnglish = true;
  bool _isDarkTheme = false;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = _isDarkTheme || Theme.of(context).brightness == Brightness.dark;

    final List<OnboardingModel> pages = [
      OnboardingModel(
        image: isDark ? AppAssets.onboarding1Dark : AppAssets.onboarding1,
        title: AppLocalizations.of(context)!.onboardingTitle1,
        description: AppLocalizations.of(context)!.onboardingDesc1,
        isFirstPage: true,
      ),
      OnboardingModel(
        image: isDark ? AppAssets.onboarding2Dark : AppAssets.onboarding2,
        title: AppLocalizations.of(context)!.onboardingTitle2,
        description: AppLocalizations.of(context)!.onboardingDesc2,
        isFirstPage: false,
      ),
      OnboardingModel(
        image: isDark ? AppAssets.onboarding3Dark : AppAssets.onboarding3,
        title: AppLocalizations.of(context)!.onboardingTitle3,
        description: AppLocalizations.of(context)!.onboardingDesc3,
        isFirstPage: false,
      ),
      OnboardingModel(
        image: isDark ? AppAssets.onboarding4Dark : AppAssets.onboarding4,
        title: AppLocalizations.of(context)!.onboardingTitle4,
        description: AppLocalizations.of(context)!.onboardingDesc4,
        isFirstPage: false,
      ),
    ];

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              _buildHeader(context, isDark),
              const SizedBox(height: 20),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: pages.length,
                  onPageChanged: (index) => setState(() => _currentIndex = index),
                  itemBuilder: (context, index) {
                    return OnboardingPageItem(
                      model: pages[index],
                      isDark: isDark,
                      isEnglish: _isEnglish,
                      isDarkTheme: _isDarkTheme,
                      onLanguageChanged: (val) {
                        setState(() => _isEnglish = val);
                      },
                      onThemeChanged: (val) {
                        setState(() {
                          _isDarkTheme = val;
                        });
                        MyApp.of(context)?.changeTheme(
                          val ? ThemeMode.dark : ThemeMode.light,
                        );
                      },
                    );
                  },
                ),
              ),
              OnboardingPageIndicator(
                itemCount: pages.length,
                currentIndex: _currentIndex,
              ),
              const SizedBox(height: 20),
              OnboardingActionButton(
                text: _getButtonText(context, pages.length),
                onPressed: () => _onNextPressed(pages.length),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isDark) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _currentIndex > 0
            ? IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Theme.of(context).primaryColor),
          onPressed: () => _pageController.previousPage(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          ),
        )
            : const SizedBox(width: 48),

        Image.asset(
          isDark ? AppAssets.eventlyLogoDark : AppAssets.eventlyLogo,
          height: 35,
        ),

        TextButton(
          onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.loginRouteName),
          child: Text(
            AppLocalizations.of(context)!.skip,
            style: AppStyles.medium16MainColor,
          ),
        )
      ]
    );
  }

  String _getButtonText(BuildContext context, int totalPages) {
    if (_currentIndex == 0) return AppLocalizations.of(context)!.letsStart;
    if (_currentIndex == totalPages - 1) return AppLocalizations.of(context)!.getNextStarted;
    return AppLocalizations.of(context)!.next;
  }

  void _onNextPressed(int totalPages) {
    if (_currentIndex < totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.loginRouteName);
    }
  }
}