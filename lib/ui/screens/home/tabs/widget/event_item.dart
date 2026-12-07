import 'package:evently_app/core/utils/app_routes.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/model/category_model.dart';
import 'package:evently_app/model/event.dart';
import 'package:evently_app/ui/screens/event_details/event_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:evently_app/firebase_utils.dart';
import 'package:firebase_auth/firebase_auth.dart';

class EventItem extends StatelessWidget {
  final Event event;

  const EventItem({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    var height = context.height;
    var width = context.width;

    String eventImage = Category.getCategories()
        .firstWhere(
          (cat) => cat.nameEn.toLowerCase() == event.eventName.toLowerCase(),
          orElse: () => Category.getCategories().first,
        )
        .getCategoryImage(isDark);

    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.eventDetailsRouteName,
          arguments: event,
        );
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Theme.of(context).dividerColor, width: 2),
          image: DecorationImage(
            image: AssetImage(eventImage),
            fit: BoxFit.cover,
          ),
        ),
        height: height * 0.25,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              margin: EdgeInsets.symmetric(
                horizontal: width * 0.02,
                vertical: height * 0.01,
              ),
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.02,
                vertical: height * 0.01,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Theme.of(context).highlightColor,
                border: Border.all(
                  color: Theme.of(context).dividerColor,
                  width: 2,
                ),
              ),
              child: Text(
                DateFormat('dd/MMM').format(event.eventDate),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(
                horizontal: width * 0.02,
                vertical: height * 0.01,
              ),
              padding: EdgeInsets.symmetric(horizontal: width * 0.02),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Theme.of(context).highlightColor,
                border: Border.all(
                  color: Theme.of(context).dividerColor,
                  width: 2,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      event.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      String uId = FirebaseAuth.instance.currentUser?.uid ?? '';
                      FirebaseUtils.updateFavoriteStatus(event, uId);
                    },
                    icon: Icon(
                      event.isFavorite
                          ? Icons.favorite
                          : Icons.favorite_border_outlined,
                      color: Theme.of(context).primaryColor,
                      size: 25,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
