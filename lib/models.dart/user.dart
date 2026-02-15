class MyUser {

  static const String collectionName = "Users";

  String id;
  String email;
  String name;

  MyUser({
    required this.id,
    required this.email,
    required this.name,
  });

  MyUser.fromFireStore(Map<String, dynamic> data)
      : this(
          id: "",
          email: data['email'],
          name: data['name'],
        );

  Map<String, dynamic> toFireStore() {
    return {
      'email': email,
      'name': name,
    };
  }
}
