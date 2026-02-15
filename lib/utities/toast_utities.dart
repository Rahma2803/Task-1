import 'package:evently/utities/app_colors.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ToastUtities {
  static Future<bool?> ToastMessage(String msg){
    return Fluttertoast.showToast(
        msg: msg,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 1,
        backgroundColor: AppColors.whiteColor,
        textColor: AppColors.darkBlueColor,
        fontSize: 16.0
    );
  }
}