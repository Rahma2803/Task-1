import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:evently/firebase_utils.dart';
import 'package:evently/models.dart/event.dart';
import 'package:evently/models.dart/event_modal.dart';
import 'package:evently/utities/toast_utities.dart';
import 'package:flutter/material.dart';

class EventListProvider extends ChangeNotifier{
     List<EventModel> events=[];
     List<EventModel> filterEvents=[];
     List<EventModel> favEvents=[];
     final List<EventTabModel> eventsList = [
      EventTabModel(titleKey: "all".tr(), icon: Icons.apps),
      EventTabModel(titleKey: "sport".tr(), icon: Icons.sports_soccer),
      EventTabModel(titleKey: "birthday".tr(), icon: Icons.cake),
      EventTabModel(titleKey: "meeting".tr(), icon: Icons.meeting_room),
      EventTabModel(titleKey: "book_club".tr(), icon: Icons.menu_book),
      EventTabModel(titleKey: "exhibition".tr(), icon: Icons.museum),
    ];
     int selectedIndex = 0;
     Future<void> getEventsFromFirBase(String uId) async {
        QuerySnapshot<EventModel> querySnapshot = await FirebaseUtils.getEventsCollection(uId).get();
        events = querySnapshot.docs.map((doc){
            final event = doc.data();
            event.id = doc.id; 
            return event;
        }).toList();
        events.sort((e1,e2){
            return e1.date.compareTo(e2.date);
        });
        filterEvents = events;
        notifyListeners();
     }
    
     Future<void> getFilterEventsFromFirBase(String uId) async {
        QuerySnapshot<EventModel> querySnapshot = await FirebaseUtils.getEventsCollection(uId).get();
        events = querySnapshot.docs.map((doc){
            final event = doc.data();
            event.id = doc.id; 
            return event;
        }).toList();
         events.sort((e1,e2){
            return e1.date.compareTo(e2.date);
        });
        filterEvents  = events.where((event){
          return event.type == eventsList[selectedIndex].titleKey;
        }).toList();
        
        notifyListeners();
     }
     void changeIndex(int newSelectedIndex, List<EventTabModel> eventsNamesList, String uId){
       selectedIndex = newSelectedIndex;
       selectedIndex == 0 ? getEventsFromFirBase(uId) : getFilterEventsFromFirBase(uId);
     }

     void updateFav(EventModel event,String uId){
          FirebaseUtils.getEventsCollection(uId).doc(event.id).update(
            {"isFav" : !event.isFav}
          ).timeout(Duration(milliseconds: 500),onTimeout: (){

          });
          selectedIndex == 0 ? getEventsFromFirBase(uId) : getFilterEventsFromFirBase(uId);
          getFavEvents(uId);
     }
     void updateEvent(EventModel event,String uId){
          FirebaseUtils.getEventsCollection(uId).doc(event.id).update(
            {
              'title': event.title,
              'description': event.description,
              'image': event.image,
              'type': event.type,
              'date': event.date.millisecondsSinceEpoch,
              "time" : event.time,
          }
        ).then((value){
           ToastUtities.ToastMessage("Event Updated");
           selectedIndex == 0 ? getEventsFromFirBase(uId) : getFilterEventsFromFirBase(uId);
        });
          
     }
      void getFavEvents(String uId) async{
        QuerySnapshot<EventModel> querySnapshot = await FirebaseUtils.getEventsCollection(uId).get();
        events = querySnapshot.docs.map((doc){
            final event = doc.data();
            event.id = doc.id; 
            return event;
        }).toList();
         events.sort((e1,e2){
            return e1.date.compareTo(e2.date);
        });
        favEvents  = events.where((event){
          return event.isFav == true;
        }).toList();
        
        notifyListeners();
      }

      void deleteEvent(EventModel event,String uId) {
         FirebaseUtils.getEventsCollection(uId).doc(event.id).delete();
         selectedIndex == 0 ? getEventsFromFirBase(uId) : getFilterEventsFromFirBase(uId);
     }



}

