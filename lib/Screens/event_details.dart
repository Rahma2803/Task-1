import 'package:easy_localization/easy_localization.dart';
import 'package:evently/providers/event_list_provider.dart';
import 'package:evently/providers/user_provider.dart';
import 'package:evently/utities/app_colors.dart';
import 'package:evently/utities/app_routes.dart';
import 'package:evently/utities/conext_extentions.dart';
import 'package:flutter/material.dart';
import 'package:evently/models.dart/event_modal.dart';
import 'package:provider/provider.dart';

class EventDetailsScreen extends StatelessWidget {
  final EventModel event;
  late EventListProvider eventsProvider;
  late UserProvider userProvider;
  EventDetailsScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    final textTheme = context.theme.textTheme;
    final isDark = context.watchTheme.isDarkMode();
    eventsProvider = context.read<EventListProvider>();
    userProvider = Provider.of<UserProvider>(context);
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: context.theme.scaffoldBackgroundColor,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: IconButton.styleFrom(
                              backgroundColor: isDark
                                  ? AppColors.navyColor
                                  : AppColors.whiteColor,

                              foregroundColor: isDark
                                  ? AppColors.whiteColor
                                  : AppColors.darkBlueColor,
        
                              side: BorderSide(
                                color: isDark
                                    ? AppColors.blueColor
                                    : AppColors.lightGreyColor,
                                width: 1,
                                
                              ),
                               shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                              ),
                            ),
          icon: Icon(Icons.arrow_back_ios_new_rounded),
          iconSize: 24,
          color: isDark ? AppColors.blueColor : AppColors.darkBlueColor,
        ),
        centerTitle: true,
        title: Text("event_details".tr(), style: textTheme.titleLarge,),
        actions: [
          IconButton(
          onPressed: () {
               Navigator.pushNamed(
                        context,
                        AppRoutes.updateEventRouteName,
                        arguments: event,
                      );
          },
          style: IconButton.styleFrom(
                              backgroundColor: isDark
                                  ? AppColors.navyColor
                                  : AppColors.whiteColor,

                              foregroundColor: isDark
                                  ? AppColors.whiteColor
                                  : AppColors.darkBlueColor,
        
                              side: BorderSide(
                                color: isDark
                                    ? AppColors.blueColor
                                    : AppColors.lightGreyColor,
                                width: 1,
                                
                              ),
                               shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                              ),
                            ),
          icon: Icon(Icons.edit),
          iconSize: 24,
          color: isDark ? AppColors.blueColor : AppColors.darkBlueColor,
        ),
        SizedBox(width: context.w*0.01,),
        IconButton(
          onPressed: () {
            showDeleteDialog(context, event.id);
          },
          style: IconButton.styleFrom(
                              backgroundColor: isDark
                                  ? AppColors.navyColor
                                  : AppColors.whiteColor,

                              foregroundColor: AppColors.redColor,
        
                              side: BorderSide(
                                color: isDark
                                    ? AppColors.blueColor
                                    : AppColors.lightGreyColor,
                                width: 1,
                                
                              ),
                               shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                              ),
                            ),
          icon: Icon(Icons.delete),
          iconSize: 24,
        ),
        SizedBox(width: context.w*0.04,),
        ],
      ),
      body: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: context.w*0.04),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: context.h*0.03,
          children: [
            Container(
                height: context.h*0.25,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                    fit: BoxFit.fill,
                    image: AssetImage(
                     event.image,
                    ),
                  ),
                  border: Border.all(
                    color: isDark ? AppColors.blueColor : AppColors.lightGreyColor, 
                    width: 1,
                  ),
                ),
             ),
             Text(event.title.tr(),style: textTheme.titleLarge,),
             Container(
              height: context.h*(100/812),
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: context.h*0.04,vertical: context.w*0.02),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: isDark ? AppColors.lightNavyColor : AppColors.whiteColor,
                  border: Border.all(
                    color: isDark ? AppColors.blueColor : AppColors.lightGreyColor, 
                    width: 1,
                  ),
                ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    height: context.h*(60/812),
                    width: context.h*(60/812),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: isDark ? AppColors.lightNavyColor : AppColors.lightBlueColor,
                        border: Border.all(
                          color: isDark ? AppColors.blueColor : AppColors.lightGreyColor, 
                          width: 1,
                        ),
                    ),
                    child: Center(child: Icon(Icons.calendar_month_rounded, size: 30,color: isDark ? AppColors.blueColor : AppColors.darkBlueColor,)),
                  ),
                  SizedBox(width: context.w*0.02,),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                         Text(DateFormat("d MMM").format(event.date),style: textTheme.labelMedium,),
                         Text(event.time, style:textTheme.bodyLarge)
                      ]
                    ),
                  )
                ],
              ),
             ),
             Text("description".tr(),style: textTheme.titleLarge,),
             Container(
              height: context.h*(179/812),
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: context.h*0.02,vertical: context.w*0.02),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: isDark ? AppColors.lightNavyColor : AppColors.whiteColor,
                  border: Border.all(
                    color: isDark ? AppColors.blueColor : AppColors.lightGreyColor, 
                    width: 1,
                  ),
                ),
              child: Text(event.description.tr(),style: textTheme.bodyLarge,),
             )

          ],
        ),
      ),
    );
  }
  void showDeleteDialog(BuildContext context, String id) {
  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: Text("Delete Event"),
      content: Text("Are you sure?"),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text("Cancel",style: TextStyle(color: AppColors.darkGreyColor),),
        ),
        TextButton(
          onPressed: () async {
            eventsProvider.deleteEvent(event,userProvider.currentUser!.id);
            Navigator.pop(context); 
            Navigator.pop(context); 
          },
          child: Text("Delete",style: TextStyle(color: AppColors.darkBlueColor),),
        ),

      ],
    ),
  );
}
}
