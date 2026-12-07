import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/model/event.dart';
import 'package:evently_app/model/my_user.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseUtils {
  static CollectionReference<MyUser> getUsersCollection() {
    return FirebaseFirestore.instance
        .collection(MyUser.collectionName)
        .withConverter<MyUser>(
      fromFirestore: (snapshot, options) =>
          MyUser.fromJson(snapshot.data()!),
      toFirestore: (user, options) => user.toJson(),
    );
  }

  static CollectionReference<Event> getEventCollection(String uId) {
    return getUsersCollection()
        .doc(uId)
        .collection(Event.collectionName)
        .withConverter<Event>(
      fromFirestore: (snapshot, options) =>
          Event.fromJson(snapshot.data()!),
      toFirestore: (value, options) => value.toJson(),
    );
  }

  static Future<void> addEventToFireStore(Event event, String uId) {
    CollectionReference<Event> collectionRef = getEventCollection(uId);
    DocumentReference<Event> docRef = collectionRef.doc();
    event.id = docRef.id;
    return docRef.set(event);
  }

  static Stream<QuerySnapshot<Event>> getEventsStream(String uId) {
    return getEventCollection(uId)
        .orderBy('dateTime', descending: false)
        .snapshots();
  }

  static Future<void> addUserInFireStore(MyUser myUser) {
    CollectionReference<MyUser> collectionRef = getUsersCollection();
    DocumentReference<MyUser> docRef = collectionRef.doc(myUser.id);
    return docRef.set(myUser);
  }

  static Future<MyUser?> getUserFromFireStore(String uId) async {
    var doc = await getUsersCollection().doc(uId).get();
    return doc.data();
  }

  static Future<void> updateFavoriteStatus(Event event, String uId) {
    return getEventCollection(uId)
        .doc(event.id)
        .update({'isFavorite': !event.isFavorite});
  }

  static Future<void> updateEventInFireStore(Event event, String uId) {
    return getEventCollection(uId).doc(event.id).update(event.toJson());
  }

  static Future<void> deleteEventFromFireStore(String eventId, String uId) {
    return getEventCollection(uId).doc(eventId).delete();
  }

  static Future<MyUser?> signInWithGoogle() async {
    try {
      await GoogleSignIn.instance.initialize(
        serverClientId:
        '676033009233-205rrepcd4cebvnk23mfvmmsunefv2sr.apps.googleusercontent.com',
      );
      final GoogleSignInAccount googleUser =
      await GoogleSignIn.instance.authenticate();

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      final OAuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential =
      await FirebaseAuth.instance.signInWithCredential(credential);
      final User? firebaseUser = userCredential.user;
      if (firebaseUser == null) return null;

      MyUser? existingUser = await getUserFromFireStore(firebaseUser.uid);
      if (existingUser != null) {
        return existingUser;
      }

      MyUser newUser = MyUser(
        id: firebaseUser.uid,
        name: firebaseUser.displayName ?? 'User',
        email: firebaseUser.email ?? '',
      );
      await addUserInFireStore(newUser);
      return newUser;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        return null;
      }
      rethrow;
    }
  }
}