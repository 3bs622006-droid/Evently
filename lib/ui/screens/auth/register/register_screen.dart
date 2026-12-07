import 'package:evently_app/core/utils/app_assets.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_routes.dart';
import 'package:evently_app/core/utils/app_style.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/firebase_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/model/my_user.dart';
import 'package:evently_app/ui/common/widgets/custom_elevated_button.dart';
import 'package:evently_app/ui/common/widgets/custom_text_feild.dart';
import 'package:evently_app/ui/screens/onboarding/providers/user_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../common/widgets/dialog_utils.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var rePasswordController = TextEditingController();
  var formKey = GlobalKey<FormState>();

  bool isPasswordObscure = true;
  bool isRePasswordObscure = true;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    rePasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.04,
            ),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: height * 0.02,
                children: [
                  SizedBox(height: height * 0.02),
                  Center(
                    child: Image.asset(
                      isDark
                          ? AppAssets.eventlyLogoDark
                          : AppAssets.eventlyLogo,
                      height: 36,
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(height: height * 0.03),
                  Text(
                    AppLocalizations.of(context)!.createYourAccount,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  CustomTextField(
                    filled: true,
                    fillColor: Theme.of(context).highlightColor,
                    hintText: AppLocalizations.of(context)!.enterYourName,
                    hintStyle: Theme.of(context).textTheme.bodyLarge,
                    prefixIcon: Icon(
                      Icons.person_outline_rounded,
                      color: AppColors.whiteDarkColor,
                      size: 25,
                    ),
                    controller: nameController,
                    validator: (text) {
                      if (text == null || text.trim().isEmpty) {
                        return 'Please enter Name.';
                      }
                      return null;
                    },
                  ),
                  CustomTextField(
                    filled: true,
                    fillColor: Theme.of(context).highlightColor,
                    hintText: AppLocalizations.of(context)!.enterYourEmail,
                    hintStyle: Theme.of(context).textTheme.bodyLarge,
                    prefixIcon: Icon(
                      Icons.email_outlined,
                      color: AppColors.whiteDarkColor,
                      size: 25,
                    ),
                    keyboardType: TextInputType.emailAddress,
                    controller: emailController,
                    validator: (text) {
                      if (text == null || text.trim().isEmpty) {
                        return 'Please enter Email.';
                      }
                      final bool emailValid = RegExp(
                        r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                      ).hasMatch(text.trim());
                      if (!emailValid) {
                        return 'Please enter a valid Email.';
                      }
                      return null;
                    },
                  ),
                  CustomTextField(
                    filled: true,
                    fillColor: Theme.of(context).highlightColor,
                    hintText: AppLocalizations.of(context)!.enterYourPassword,
                    hintStyle: Theme.of(context).textTheme.bodyLarge,
                    prefixIcon: Icon(
                      Icons.lock_outline_rounded,
                      color: AppColors.whiteDarkColor,
                      size: 25,
                    ),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          isPasswordObscure = !isPasswordObscure;
                        });
                      },
                      icon: Icon(
                        isPasswordObscure
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: AppColors.whiteDarkColor,
                        size: 25,
                      ),
                    ),
                    keyboardType: TextInputType.visiblePassword,
                    controller: passwordController,
                    obscureText: isPasswordObscure,
                    validator: (text) {
                      if (text == null || text.trim().isEmpty) {
                        return 'Please enter Password.';
                      }
                      if (text.length < 6) {
                        return 'Password should be at least 6 characters.';
                      }
                      return null;
                    },
                  ),
                  CustomTextField(
                    filled: true,
                    fillColor: Theme.of(context).highlightColor,
                    hintText: AppLocalizations.of(context)!.confirmYourPassword,
                    hintStyle: Theme.of(context).textTheme.bodyLarge,
                    prefixIcon: Icon(
                      Icons.lock_outline_rounded,
                      color: AppColors.whiteDarkColor,
                      size: 25,
                    ),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          isRePasswordObscure = !isRePasswordObscure;
                        });
                      },
                      icon: Icon(
                        isRePasswordObscure
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: AppColors.whiteDarkColor,
                        size: 25,
                      ),
                    ),
                    keyboardType: TextInputType.visiblePassword,
                    controller: rePasswordController,
                    obscureText: isRePasswordObscure,
                    validator: (text) {
                      if (text == null || text.trim().isEmpty) {
                        return 'Please enter Password.';
                      }
                      if (text != passwordController.text) {
                        return "Re-Password doesn't match password.";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: height * 0.01),
                  CustomElevatedButton(
                    onPressed: () {
                      register(context);
                    },
                    verticalPadding: height * 0.015,
                    child: Text(
                      AppLocalizations.of(context)!.signUp,
                      style: AppStyles.medium20WhiteColor,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        AppLocalizations.of(context)!.alreadyHaveAnAccount,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          AppLocalizations.of(context)!.login,
                          style:
                          Theme.of(context).textTheme.labelLarge?.copyWith(
                            decoration: TextDecoration.underline,
                            decorationColor:
                            Theme.of(context).primaryColor,
                            decorationThickness: 2,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          thickness: 2,
                          color: Theme.of(context).dividerColor,
                          indent: width * 0.02,
                          endIndent: width * 0.04,
                        ),
                      ),
                      Text(
                        AppLocalizations.of(context)!.or,
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      Expanded(
                        child: Divider(
                          thickness: 2,
                          color: Theme.of(context).dividerColor,
                          indent: width * 0.04,
                          endIndent: width * 0.02,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: height * 0.01),
                  CustomElevatedButton(
                    onPressed: () {
                      signUpWithGoogle(context);
                    },
                    backgroundColor: Theme.of(context).highlightColor,
                    borderColor: Theme.of(context).dividerColor,
                    verticalPadding: height * 0.015,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: width * 0.04,
                      children: [
                        Image.asset(AppAssets.googleLogo),
                        Text(
                          AppLocalizations.of(context)!.signUpWithGoogle,
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> signUpWithGoogle(BuildContext context) async {
    try {
      DialogUtils.showLoading(context: context, loadingMessage: 'Loading...');
      MyUser? user = await FirebaseUtils.signInWithGoogle();
      if (!context.mounted) return;
      DialogUtils.hideLoading(context: context);

      if (user == null) return;

      Provider.of<UserProvider>(context, listen: false).updateUser(user);
      Navigator.of(context).pushNamedAndRemoveUntil(
        AppRoutes.homeRouteName,
            (route) => false,
      );
    } catch (e) {
      if (!context.mounted) return;
      DialogUtils.hideLoading(context: context);
      DialogUtils.showMessage(
        context: context,
        message: e.toString(),
        title: 'Error',
        posActionsName: 'Ok',
      );
    }
  }

  Future<void> register(BuildContext context) async {
    if (formKey.currentState?.validate() == true) {
      try {
        DialogUtils.showLoading(context: context, loadingMessage: 'Waiting...');
        final credential =
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: emailController.text.trim(),
          password: passwordController.text,
        );
        MyUser myUser = MyUser(
          id: credential.user?.uid ?? '',
          name: nameController.text.trim(),
          email: emailController.text.trim(),
        );
        await FirebaseUtils.addUserInFireStore(myUser);

        if (!context.mounted) return;
        var userProvider = Provider.of<UserProvider>(context, listen: false);
        userProvider.updateUser(myUser);
        await credential.user?.updateDisplayName(nameController.text.trim());

        if (!context.mounted) return;
        DialogUtils.hideLoading(context: context);
        DialogUtils.showMessage(
          context: context,
          message: 'Register Successfully',
          title: 'Success',
          posActionsName: 'Ok',
          onPosAction: () {
            Navigator.of(context).pushNamedAndRemoveUntil(
              AppRoutes.homeRouteName,
                  (route) => false,
            );
          },
        );
      } on FirebaseAuthException catch (e) {
        if (!context.mounted) return;
        DialogUtils.hideLoading(context: context);

        String errorMessage = e.message ?? 'Something went wrong.';
        if (e.code == 'weak-password') {
          errorMessage = 'The password provided is too weak.';
        } else if (e.code == 'email-already-in-use') {
          errorMessage = 'The account already exists for that email.';
        } else if (e.code == 'network-request-failed') {
          errorMessage = 'No Internet Connection.';
        }

        DialogUtils.showMessage(
          context: context,
          message: errorMessage,
          title: 'Error',
          posActionsName: 'Ok',
        );
      } catch (e) {
        if (!context.mounted) return;
        DialogUtils.hideLoading(context: context);
        DialogUtils.showMessage(
          context: context,
          message: e.toString(),
          title: 'Error',
          posActionsName: 'Ok',
        );
      }
    }
  }
}