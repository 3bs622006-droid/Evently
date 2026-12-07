import 'package:evently_app/core/utils/app_assets.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/ui/common/widgets/custom_elevated_button.dart';
import 'package:evently_app/ui/common/widgets/custom_text_feild.dart';
import 'package:evently_app/ui/common/widgets/dialog_utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ForgetPasswordScreen extends StatefulWidget {
  static const String routeName = '/forget-password';

  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final TextEditingController emailController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  Future<void> _resetPassword() async {
    if (formKey.currentState?.validate() == true) {
      DialogUtils.showLoading(
        context: context,
        loadingMessage: 'Sending reset link...',
      );
      try {
        await FirebaseAuth.instance.sendPasswordResetEmail(
          email: emailController.text.trim(),
        );
        if (!mounted) return;
        DialogUtils.hideLoading(context: context);
        DialogUtils.showMessage(
          context: context,
          title: 'Success',
          message: 'Password reset link has been sent to your email.',
          posActionsName: 'Ok',
          onPosAction: () {
            Navigator.pop(context);
          },
        );
      } on FirebaseAuthException catch (e) {
        if (!mounted) return;
        DialogUtils.hideLoading(context: context);
        String errorMessage = e.message ?? 'Something went wrong.';
        if (e.code == 'user-not-found') {
          errorMessage = 'No user found with this email.';
        } else if (e.code == 'invalid-email') {
          errorMessage = 'Please enter a valid email address.';
        } else if (e.code == 'network-request-failed') {
          errorMessage = 'No Internet Connection.';
        }
        DialogUtils.showMessage(
          context: context,
          title: 'Error',
          message: errorMessage,
          posActionsName: 'Ok',
        );
      } catch (e) {
        if (!mounted) return;
        DialogUtils.hideLoading(context: context);
        DialogUtils.showMessage(
          context: context,
          title: 'Error',
          message: e.toString(),
          posActionsName: 'Ok',
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    var height = context.height;
    var width = context.width;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leadingWidth: width * 0.15,
        leading: Padding(
          padding: EdgeInsetsDirectional.only(start: width * 0.04),
          child: Center(
            child: InkWell(
              onTap: () => Navigator.pop(context),
              borderRadius: BorderRadius.circular(8),
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Theme.of(context).highlightColor,
                  border: Border.all(
                    color: Theme.of(context).dividerColor,
                    width: 1.5,
                  ),
                ),
                child: Icon(
                  Icons.arrow_back_ios_new,
                  size: 16,
                  color: Theme.of(context).primaryColor,
                ),
              ),
            ),
          ),
        ),
        title: Text(
          AppLocalizations.of(context)!.forgetPassword,
          style: Theme.of(context).textTheme.headlineLarge,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.04,
            vertical: height * 0.02,
          ),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: height * 0.02),
                Image.asset(
                  isDark
                      ? AppAssets.resetPasswordDark
                      : AppAssets.resetPassword,
                  height: height * 0.36,
                  fit: BoxFit.contain,
                ),
                SizedBox(height: height * 0.03),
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
                        r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                        .hasMatch(text.trim());
                    if (!emailValid) {
                      return 'Please enter a valid Email.';
                    }
                    return null;
                  },
                ),
                SizedBox(height: height * 0.03),
                CustomElevatedButton(
                  onPressed: _resetPassword,
                  verticalPadding: height * 0.015,
                  child: Text(
                    AppLocalizations.of(context)!.resetPassword,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}