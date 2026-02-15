import 'package:evently/models.dart/user.dart';
import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier{
  MyUser? currentUser;
  void updateUser(MyUser newUser){
    currentUser = newUser;
    notifyListeners();
  }
}