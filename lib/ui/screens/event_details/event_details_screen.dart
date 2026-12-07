import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_routes.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/firebase_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/model/category_model.dart';
import 'package:evently_app/model/event.dart';
import 'package:evently_app/ui/common/widgets/dialog_utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class EventDetailsScreen extends StatelessWidget {
  static const String routeName = '/event-details';

  const EventDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Event event = ModalRoute.of(context)!.settings.arguments as Event;
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    var height = context.height;
    var width = context.width;
    var locale = Localizations.localeOf(context).languageCode;

    String eventImage = Category.getCategories()
        .firstWhere(
          (cat) => cat.nameEn.toLowerCase() == event.eventName.toLowerCase(),
      orElse: () => Category.getCategories().first,
    )
        .getCategoryImage(isDark);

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
          AppLocalizations.of(context)!.eventDetails,
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(
                context,
                AppRoutes.addEventRouteName,
                arguments: event,
              );
            },
            icon: Icon(
              Icons.edit_outlined,
              color: Theme.of(context).primaryColor,
            ),
          ),
          IconButton(
            onPressed: () => _deleteEvent(context, event),
            icon: const Icon(
              Icons.delete_outline,
              color: AppColors.redColor,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.02,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: height * 0.23,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Theme.of(context).dividerColor,
                  width: 1.5,
                ),
                image: DecorationImage(
                  image: AssetImage(eventImage),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: height * 0.02),
            Text(
              event.title,
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                color: Theme.of(context).primaryColor,
              ),
            ),
            SizedBox(height: height * 0.02),
            Container(
              padding: EdgeInsets.all(width * 0.03),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Theme.of(context).highlightColor,
                border: Border.all(
                  color: Theme.of(context).dividerColor,
                  width: 1.5,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color:
                      Theme.of(context).primaryColor.withValues(alpha: 0.1),
                    ),
                    child: Icon(
                      Icons.calendar_month_outlined,
                      color: Theme.of(context).primaryColor,
                      size: 28,
                    ),
                  ),
                  SizedBox(width: width * 0.03),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        DateFormat('dd MMMM yyyy', locale)
                            .format(event.eventDate),
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      SizedBox(height: height * 0.005),
                      Text(
                        event.eventTime,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: height * 0.02),
            Text(
              AppLocalizations.of(context)!.description,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            SizedBox(height: height * 0.01),
            Text(
              event.desc,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }

  void _deleteEvent(BuildContext context, Event event) {
    final l10n = AppLocalizations.of(context)!;
    DialogUtils.showMessage(
      context: context,
      title: l10n.deleteEvent,
      message: l10n.deleteEventConfirmation,
      posActionsName: l10n.delete,
      onPosAction: () async {
        String uId = FirebaseAuth.instance.currentUser?.uid ?? '';
        DialogUtils.showLoading(
          context: context,
          loadingMessage: l10n.loading,
        );
        try {
          await FirebaseUtils.deleteEventFromFireStore(event.id, uId);
          if (!context.mounted) return;
          DialogUtils.hideLoading(context: context);
          Navigator.pop(context);
        } catch (e) {
          if (!context.mounted) return;
          DialogUtils.hideLoading(context: context);
          DialogUtils.showMessage(
            context: context,
            title: l10n.error,
            message: e.toString(),
            posActionsName: l10n.ok,
          );
        }
      },
      negActionsName: l10n.cancel,
    );
  }
}