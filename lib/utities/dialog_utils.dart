import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class DialogUtils {
  static void showLoading({required BuildContext context,required String loadingMessage,}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          content: Row(
            children: [
              const CircularProgressIndicator(),
              const SizedBox(width: 10),
              Text(
                loadingMessage.tr(),
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ],
          ),
        );
      },
    );
  }
  static void hideLoading({required BuildContext context}){
    Navigator.pop(context);
  }

  static void showMessage({required BuildContext context,required String message,String? title = '',String? posActionName,VoidCallback? posAction,String? negActionName,VoidCallback? negAction,}) {
      List<Widget> actions = [];
        if (posActionName != null) {
          actions.add(
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                if (posAction != null) {
                  posAction();
                }
              },
              child: Text(
                posActionName,
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ),
          );
      }
       if (negActionName != null) {
          actions.add(
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                if (negAction != null) {
                  negAction();
                }
              },
              child: Text(
                negActionName,
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ),
          );
      }
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          content: Text(
            message,
            style: Theme.of(context).textTheme.labelMedium,
          ),
          title: Text(
            title!,
            style: Theme.of(context).textTheme.labelMedium,
          ),
          actions: actions,
        ),
      );
    } 

}
