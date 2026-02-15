import 'package:easy_localization/easy_localization.dart';
import 'package:evently/models.dart/event_modal.dart';
import 'package:evently/providers/event_list_provider.dart';
import 'package:evently/providers/user_provider.dart';
import 'package:evently/utities/app_colors.dart';
import 'package:evently/utities/app_routes.dart';
import 'package:evently/utities/conext_extentions.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EventItem extends StatelessWidget {
  EventModel event;
  late EventListProvider eventsProvider;
  late UserProvider userProvider;
  EventItem({super.key,required this.event});

  @override
  Widget build(BuildContext context) {
    userProvider = Provider.of<UserProvider>(context);
    eventsProvider = Provider.of<EventListProvider>(context);
    final textTheme = context.theme.textTheme;
    final isDark = context.watchTheme.isDarkMode();
    return Container(
      margin: EdgeInsets.symmetric(horizontal: context.w*0.02),
      height: context.h*0.35,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          fit: BoxFit.fill,
          image: AssetImage(
            event.image
          ),
        ),

        border: Border.all(
          color: isDark ? AppColors.blueColor : AppColors.lightGreyColor, 
          width: 1,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: context.w*0.02, vertical: context.h*0.01),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: context.w*0.02, vertical: context.h*0.02),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: isDark ? AppColors.navyColor : AppColors.lightBlueColor,
                border: Border.all(
                  color: isDark ? AppColors.blueColor : AppColors.transparentColor, 
                  width: 1,
                ),
              ),
              child: Text(DateFormat("d MMM").format(event.date), style: textTheme.labelMedium,),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: context.w*0.02, vertical: context.h*0.012),
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: isDark ? AppColors.navyColor : AppColors.lightBlueColor,
                border: Border.all(
                  color: isDark ? AppColors.blueColor : AppColors.transparentColor, 
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(child: Text(event.title, style: textTheme.titleSmall,)),
                  IconButton(
                    onPressed: (){
                      eventsProvider.updateFav(event,userProvider.currentUser!.id);
                    },
                    icon: Icon(event.isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded),
                    color: isDark ? AppColors.blueColor :  AppColors.darkBlueColor,
                    iconSize: 30,
                    padding: EdgeInsets.zero, 
                    constraints: const BoxConstraints(),
                  ),
                  IconButton(
                    onPressed: (){
                       Navigator.pushNamed(
                        context,
                        AppRoutes.eventDetailsRouteName,
                        arguments: event,
                      );
                    },
                    icon: Icon(Icons.menu_book),
                    color: isDark ? AppColors.blueColor :  AppColors.darkBlueColor,
                    iconSize: 30,
                    padding: EdgeInsets.zero, 
                    constraints: const BoxConstraints(),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}