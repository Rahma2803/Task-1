import 'package:easy_localization/easy_localization.dart';
import 'package:evently/utities/app_colors.dart';
import 'package:evently/utities/conext_extentions.dart';
import 'package:evently/widgets/custom_text_field.dart';
import 'package:evently/widgets/event_item.dart';
import 'package:flutter/material.dart';

class FavTab extends StatelessWidget {
  const FavTab({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = context.theme.textTheme;
    final isDark = context.watchTheme.isDarkMode();
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Container(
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
      ),
    );
  }
}