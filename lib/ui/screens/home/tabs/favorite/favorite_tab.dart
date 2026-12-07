import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/core/utils/size_utils.dart';
import 'package:evently_app/firebase_utils.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/model/event.dart';
import 'package:evently_app/ui/common/widgets/custom_text_feild.dart';
import 'package:evently_app/ui/screens/home/tabs/widget/event_item.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class FavoriteTab extends StatefulWidget {
  const FavoriteTab({super.key});

  @override
  State<FavoriteTab> createState() => _FavoriteTabState();
}

class _FavoriteTabState extends State<FavoriteTab> {
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;
    String uId = FirebaseAuth.instance.currentUser?.uid ?? '';

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.03,
        vertical: height * 0.02,
      ),
      child: Column(
        spacing: height * 0.02,
        children: [
          CustomTextField(
            hintText: AppLocalizations.of(context)!.searchForEvent,
            hintStyle: Theme.of(context).textTheme.bodyLarge,
            suffixIcon: Icon(
              Icons.search,
              size: 30,
              color: Theme.of(context).primaryColor,
            ),
            onChanged: (value) {
              setState(() {
                searchQuery = value.trim().toLowerCase();
              });
            },
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot<Event>>(
              stream: FirebaseUtils.getEventsStream(uId),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text(snapshot.error.toString()));
                }

                List<Event> favoriteEvents = snapshot.data?.docs
                    .map((doc) => doc.data())
                    .where((event) =>
                event.isFavorite &&
                    (searchQuery.isEmpty ||
                        event.title
                            .toLowerCase()
                            .contains(searchQuery)))
                    .toList() ??
                    [];

                if (favoriteEvents.isEmpty) {
                  return Center(
                    child: Text(
                      AppLocalizations.of(context)!.noFavoriteEvents,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  );
                }

                return ListView.separated(
                  itemBuilder: (context, index) {
                    return EventItem(event: favoriteEvents[index]);
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: height * 0.02);
                  },
                  itemCount: favoriteEvents.length,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}