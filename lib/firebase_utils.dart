import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/models.dart/event_modal.dart';
import 'package:evently/models.dart/user.dart';

class FirebaseUtils {
  static CollectionReference<EventModel> getEventsCollection(String uId){
    return getUsersCollection().doc(uId)
        .collection(EventModel.collectionName)
        .withConverter<EventModel>(
          fromFirestore: (snapshot, options) {
            final data = snapshot.data()!;
            final event = EventModel.fromFirestore(data);
            event.id = snapshot.id; 
            return event;
          },
          toFirestore: (EventModel event,options)=>event.toFirestore(),
        );
  }
  static CollectionReference<MyUser> getUsersCollection() {
    return FirebaseFirestore.instance
        .collection(MyUser.collectionName)
        .withConverter<MyUser>(
          fromFirestore: (
              DocumentSnapshot<Map<String, dynamic>> snapshot,
              SnapshotOptions? options,
            ) {
              final data = snapshot.data()!;
              final user = MyUser.fromFireStore(data);
              user.id = snapshot.id; 
              return user;
            },
      toFirestore: (MyUser user, SetOptions? options) =>
          user.toFireStore(),
    );
  }

  static Future<void> addEventsToFireStore(EventModel event,String uId) {
     CollectionReference collectionRef = getEventsCollection(uId);
     DocumentReference docRef = collectionRef.doc();
     event.id = docRef.id;
     return docRef.set(event);
  }
  static Future<void> addUsersToFireStore(MyUser user) async {
     return getUsersCollection().doc(user.id).set(user);
  }

  static Future<MyUser?> readUserFromFireStore(String uId) async {
    DocumentSnapshot<MyUser> querySnapshot = await getUsersCollection().doc(uId).get();
    return querySnapshot.data();
  }

}
