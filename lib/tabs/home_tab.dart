
import 'package:easy_localization/easy_localization.dart';
import 'package:evently/providers/event_list_provider.dart';
import 'package:evently/providers/user_provider.dart';
import 'package:evently/utities/app_colors.dart';
import 'package:evently/utities/conext_extentions.dart';
import 'package:evently/widgets/event_item.dart';
import 'package:evently/widgets/tab_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});
 
  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {

   late EventListProvider eventsProvider;
   late UserProvider userProvider;
   @override
   void initState(){
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_){
       eventsProvider.getEventsFromFirBase(userProvider.currentUser!.id);
    }); 
   }
  @override
  Widget build(BuildContext context) {
    eventsProvider = Provider.of<EventListProvider>(context);
    userProvider = Provider.of<UserProvider>(context);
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
               Text(userProvider.currentUser!.name, style: textTheme.titleLarge,),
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
      body: SizedBox(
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
                length: eventsProvider.eventsList.length,
                child: TabBar(
                  isScrollable: true,
                  onTap: (value) {
                    eventsProvider.changeIndex(value,eventsProvider.eventsList,userProvider.currentUser!.id);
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
                  overlayColor: WidgetStateProperty.all( AppColors.transparentColor,),
                  tabs:eventsProvider.eventsList.map((event) {
                        return TabItem(
                            title:event.titleKey,
                            icon: event.icon,
                            isSelected: eventsProvider.selectedIndex == eventsProvider.eventsList.indexOf(event),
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
              child: eventsProvider.filterEvents.isEmpty ? 
               Text("no_events_added".tr(),style: textTheme.titleLarge,)
               : ListView.separated(
                itemBuilder: (context,index){
                  return EventItem(event: eventsProvider.filterEvents[index],);
                }, 
                separatorBuilder: (context,index){
                  return SizedBox(height: context.h*0.02,);
                }, 
                itemCount: eventsProvider.filterEvents.length
              ),
            )
          ],
        ),
      ),
    );
  }

  
}