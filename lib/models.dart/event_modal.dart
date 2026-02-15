
class EventModel {
  static const String collectionName = "Events";
  String id;
  String title;
  String description;
  String image;
  String type;
  DateTime date; 
  String time;
  bool isFav;
  EventModel({
    this.id="",
    required this.title,
    required this.description,
    required this.image,
    required this.type,
    required this.date,
    required this.time,
    this.isFav=false
  });

  // Firestore → Object
  EventModel.fromFirestore(Map<String, dynamic> data):this(
    id: data["id"],
    title: data['title'],
      description: data['description'],
      image: data['image'],
      type: data['type'],
      date: DateTime.fromMillisecondsSinceEpoch( data['date'] ),
      time: data['time'],
      isFav: data['isFav'],
  );

  // Object → Firestore
  Map<String, dynamic> toFirestore() {
    return {
      "id":id,
      'title': title,
      'description': description,
      'image': image,
      'type': type,
      'date': date.millisecondsSinceEpoch,
      "time" : time,
      "isFav":isFav
    };
  }
}
