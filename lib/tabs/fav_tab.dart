import 'package:easy_localization/easy_localization.dart';
import 'package:evently/models.dart/event_modal.dart';
import 'package:evently/providers/event_list_provider.dart';
import 'package:evently/providers/user_provider.dart';
import 'package:evently/utities/app_colors.dart';
import 'package:evently/utities/conext_extentions.dart';
import 'package:evently/widgets/custom_text_field.dart';
import 'package:evently/widgets/event_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavTab extends StatefulWidget {
  const FavTab({super.key});

  @override
  State<FavTab> createState() => _FavTabState();

  
}

class _FavTabState extends State<FavTab> {
  List<EventModel> events=[];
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
    final textTheme = context.theme.textTheme;
    final isDark = context.watchTheme.isDarkMode();
    userProvider = Provider.of<UserProvider>(context);
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: context.w*0.02),
                child: CustomTextField(text: "search_for_event".tr(),filled: true,fillColor: isDark ? AppColors.transparentColor : AppColors.whiteColor,suffix: Icon(Icons.search, size: 30, color: isDark ? AppColors.blueColor : AppColors.darkBlueColor,),),
              ),
              SizedBox(height: context.h*0.02,),
              Expanded(
              child: eventsProvider.favEvents.isEmpty ? 
               Text("no_fav_events_added".tr(),style: textTheme.titleLarge,)
               : ListView.separated(
                itemBuilder: (context,index){
                  return EventItem(event: eventsProvider.favEvents[index],);
                }, 
                separatorBuilder: (context,index){
                  return SizedBox(height: context.h*0.02,);
                }, 
                itemCount: eventsProvider.favEvents.length
              ),
            )
            ],
          ),
        ),
      ),
    );
  }
}