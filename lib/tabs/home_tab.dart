import 'package:easy_localization/easy_localization.dart';
import 'package:evently/models.dart/event.dart';
import 'package:evently/utities/app_colors.dart';
import 'package:evently/utities/conext_extentions.dart';
import 'package:evently/widgets/event_item.dart';
import 'package:evently/widgets/tab_item.dart';
import 'package:flutter/material.dart';

class HomeTab extends StatefulWidget {
  HomeTab({super.key});
 
  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
   int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    final List<EventTabModel> eventsList = [
      EventTabModel(titleKey: "all", icon: Icons.apps),

      EventTabModel(titleKey: "sport", icon: Icons.sports_soccer),

      EventTabModel(titleKey: "birthday", icon: Icons.cake),

      EventTabModel(titleKey: "meeting", icon: Icons.meeting_room),

      EventTabModel(titleKey: "gaming", icon: Icons.videogame_asset),

      EventTabModel(titleKey: "workshop", icon: Icons.build),

      EventTabModel(titleKey: "book_club", icon: Icons.menu_book),

      EventTabModel(titleKey: "exhibition", icon: Icons.museum),

      EventTabModel(titleKey: "holiday", icon: Icons.beach_access),

      EventTabModel(titleKey: "eating", icon: Icons.restaurant),
    ];
    final textTheme = context.theme.textTheme;
    final isDark = context.watchTheme.isDarkMode();
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.transparentColor ,
        title: Padding(
          padding: EdgeInsets.symmetric(horizontal: context.w * 0.04),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Text("welcome_back".tr(),style: textTheme.bodyMedium,),
               Text("john sawfat", style: textTheme.titleLarge,),
            ],
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: context.w * 0.03),
            child: Icon(isDark ? Icons.nightlight_outlined : Icons.wb_sunny_outlined, color: isDark ? AppColors.blueColor:AppColors.darkBlueColor,),
          ),
          Padding(
            padding:EdgeInsets.only(right: context.w * 0.03),
            child: Container(
              padding: EdgeInsets.all(context.w*0.02),
              decoration: BoxDecoration(
                  color: isDark ? AppColors.blueColor : AppColors.darkBlueColor, 
                  borderRadius: BorderRadius.circular(8), 
                ),
              child: Text(context.locale.languageCode == "en" ? "Eng" : "Ar", style: textTheme.labelSmall?.copyWith(color: AppColors.whiteColor) ,),
            ),
          )
        ],
      ),
      body: Container(
        width: double.infinity,
        child: Column(
          children: [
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
            Expanded(
              child: ListView.separated(
                itemBuilder: (context,index){
                  return EventItem();
                }, 
                separatorBuilder: (context,index){
                  return SizedBox(height: context.h*0.02,);
                }, 
                itemCount: 10
              ),
            )
          ],
        ),
      ),
    );
  }
}