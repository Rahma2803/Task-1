import 'package:easy_localization/easy_localization.dart';
import 'package:evently/models.dart/eventtype.dart';
import 'package:evently/utities/app_assets.dart';
import 'package:evently/utities/app_colors.dart';
import 'package:evently/utities/conext_extentions.dart';
import 'package:evently/widgets/eleveated_button.dart';
import 'package:evently/widgets/tab_item.dart';
import 'package:flutter/material.dart';

class AddEvent extends StatefulWidget {
  const AddEvent({super.key});

  @override
  State<AddEvent> createState() => _AddEventState();
}

class _AddEventState extends State<AddEvent> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    final textTheme = context.theme.textTheme;
    final isDark = context.watchTheme.isDarkMode();
   final List<EventTypeTabModel> eventsList = [
        EventTypeTabModel(
          titleKey: "sport",
          icon: Icons.sports_soccer,
          image: isDark ?  AppAssets.sportDark : AppAssets.sportLight,
        ),
        EventTypeTabModel(
          titleKey: "birthday",
          icon: Icons.cake,
          image:  isDark ?  AppAssets.bdDark : AppAssets.bdLight,
        ),
        EventTypeTabModel(
          titleKey: "meeting",
          icon: Icons.meeting_room,
          image: isDark ?  AppAssets.meetingDark : AppAssets.meetingLight,
        ),
        EventTypeTabModel(
          titleKey: "book_club",
          icon: Icons.menu_book,
          image: isDark ?  AppAssets.bookClubDark : AppAssets.bookClubLight,
        ),
        EventTypeTabModel(
          titleKey: "exhibition",
          icon: Icons.museum,
          image: isDark ?  AppAssets.exhibitionDark : AppAssets.exhibitionLight,
        ),
    ];
    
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
        title: Text("add_event".tr(), style: textTheme.titleLarge,),
      ),
      body: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: context.h*0.02),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: context.h*0.25,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                  fit: BoxFit.fill,
                  image: AssetImage(
                    eventsList[selectedIndex].image,
                  ),
                ),
                border: Border.all(
                  color: isDark ? AppColors.blueColor : AppColors.lightGreyColor, 
                  width: 1,
                ),
              ),
              ),
            Container(
              height: context.h*0.15,
              decoration: BoxDecoration(
                color: AppColors.transparentColor ,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                )
              ),
              child: DefaultTabController(
                length: eventsList.length,
                child: TabBar(
                  isScrollable: true,
                  onTap: (value) {
                    selectedIndex = value;
                    setState(() {});
                  },
                  labelColor: Colors.transparent,
                  unselectedLabelColor: Colors.transparent,
                  labelStyle: const TextStyle(color: Colors.transparent),
                  unselectedLabelStyle: const TextStyle(color: Colors.transparent),
                  dividerColor: AppColors.transparentColor,
                  indicatorColor: AppColors.transparentColor,
                  labelPadding: EdgeInsets.symmetric(horizontal: context.w*0.0001),
                  tabAlignment: TabAlignment.start,
                  overlayColor: MaterialStateProperty.all( AppColors.transparentColor,),
                  tabs:eventsList.map((event) {
                        return TabItem(
                            title:event.titleKey,
                            icon: event.icon,
                            isSelected: selectedIndex == eventsList.indexOf(event),
                            borderColor: isDark
                                ? AppColors.blueColor
                                : AppColors.lightGreyColor,
                            selectedColor: isDark
                                ? AppColors.blueColor
                                : AppColors.darkBlueColor,
                            unSelectedColor: isDark
                                ? AppColors.transparentColor
                                : AppColors.whiteColor,
                            selectedIconColor: AppColors.whiteColor,
                            unSelectedIconColor: isDark 
                                ? AppColors.blueColor 
                                : AppColors.darkBlueColor,
                            selectedTextStyle: textTheme.titleSmall?.copyWith(color: AppColors.whiteColor),
                            unSelectedTextStyle: textTheme.titleSmall
                        );
                      }).toList(),
                  )
                ),
              ),
            Text("title".tr(),style: textTheme.titleSmall,),
            Text("description".tr(),style: textTheme.titleSmall,),
            elevatedButton(text: "Add Event", onPressed: (){})
          ],
        ),
      ),
    );
  }
}