import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/firebase_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/model/event.dart';
import 'package:evently_app/ui/screens/home/tabs/widget/event_item.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class EventsListSection extends StatelessWidget {
  final String selectedCategoryName;

  const EventsListSection({
    super.key,
    required this.selectedCategoryName,
  });

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    String uId = FirebaseAuth.instance.currentUser?.uid ?? '';

    return Expanded(
      child: StreamBuilder<QuerySnapshot<Event>>(
        stream: FirebaseUtils.getEventsStream(uId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          List<Event> allEvents =
              snapshot.data?.docs.map((doc) => doc.data()).toList() ?? [];

          List<Event> filteredEvents = selectedCategoryName == 'All'
              ? allEvents
              : allEvents
              .where((event) => event.eventName == selectedCategoryName)
              .toList();

          if (filteredEvents.isEmpty) {
            return Center(child:Text(AppLocalizations.of(context)!.noEventsFound
            ));
          }

          return ListView.separated(
            itemBuilder: (context, index) {
              return EventItem(event: filteredEvents[index]);
            },
            separatorBuilder: (context, index) {
              return SizedBox(height: height * 0.02);
            },
            itemCount: filteredEvents.length,
          );
        },
      ),
    );
  }
}