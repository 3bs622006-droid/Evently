import 'package:cloud_firestore/cloud_firestore.dart';

class Event {
  static const String collectionName = 'events';

  String id;
  String title;
  String desc;
  String eventName;
  String image;
  DateTime eventDate;
  String eventTime;
  bool isFavorite;

  Event({
    this.id = '',
    required this.title,
    required this.desc,
    required this.eventName,
    required this.image,
    required this.eventDate,
    required this.eventTime,
    this.isFavorite = false,
  });

  Event.fromJson(Map<String, dynamic> data)
      : this(
    id: data['id'] ?? '',
    title: data['title'] ?? '',
    desc: data['description'] ?? data['desc'] ?? '',
    eventName: data['eventName'] ?? '',
    image: data['image'] ?? '',
    eventDate: _parseDate(data['dateTime'] ?? data['eventDate']),
    eventTime: data['time'] ?? data['eventTime'] ?? '',
    isFavorite: data['isFavorite'] ?? false,
  );

  static DateTime _parseDate(dynamic value) {
    if (value is Timestamp) return value.toDate();
    if (value is int) return DateTime.fromMillisecondsSinceEpoch(value);
    return DateTime.now();
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': desc,
      'eventName': eventName,
      'image': image,
      'dateTime': eventDate.millisecondsSinceEpoch,
      'time': eventTime,
      'isFavorite': isFavorite,
    };
  }
}