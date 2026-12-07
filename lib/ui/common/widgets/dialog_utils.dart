import 'package:evently_app/core/utils/size_utils.dart';
import 'package:flutter/material.dart';

class DialogUtils {
  static void showLoading({
    required BuildContext context,
    required String loadingMessage,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: Theme.of(context).highlightColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: Theme.of(context).dividerColor,
            width: 1.5,
          ),
        ),
        content: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: context.width * 0.04,
          children: [
            CircularProgressIndicator(
              color: Theme.of(context).primaryColor,
            ),
            Text(
              loadingMessage,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
    );
  }

  static void hideLoading({required BuildContext context}) {
    Navigator.pop(context);
  }

  static void showMessage({
    required BuildContext context,
    required String message,
    String title = '',
    String? posActionsName,
    VoidCallback? onPosAction,
    String? negActionsName,
    VoidCallback? onNegAction,
  }) {
    List<Widget> actions = [];
    if (posActionsName != null) {
      actions.add(
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            onPosAction?.call();
          },
          child: Text(
            posActionsName,
            style: Theme.of(context).textTheme.labelLarge,
          ),
        ),
      );
    }
    if (negActionsName != null) {
      actions.add(
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            onNegAction?.call();
          },
          child: Text(
            negActionsName,
            style: Theme.of(context).textTheme.labelLarge,
          ),
        ),
      );
    }
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: Theme.of(context).highlightColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: Theme.of(context).dividerColor,
            width: 1.5,
          ),
        ),
        title: title.isNotEmpty
            ? Text(
          title,
          style: Theme.of(context).textTheme.headlineSmall,
        )
            : null,
        content: Text(
          message,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        actions: actions,
      ),
    );
  }
}