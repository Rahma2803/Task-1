import 'package:easy_localization/easy_localization.dart';
import 'package:evently/firebase_utils.dart';
import 'package:evently/models.dart/event_modal.dart';
import 'package:evently/models.dart/eventtype.dart';
import 'package:evently/providers/event_list_provider.dart';
import 'package:evently/providers/user_provider.dart';
import 'package:evently/utities/app_assets.dart';
import 'package:evently/utities/app_colors.dart';
import 'package:evently/utities/conext_extentions.dart';
import 'package:evently/utities/toast_utities.dart';
import 'package:evently/widgets/custom_text_field.dart';
import 'package:evently/widgets/date_time_picker.dart';
import 'package:evently/widgets/eleveated_button.dart';
import 'package:evently/widgets/tab_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddEvent extends StatefulWidget {
  const AddEvent({super.key});

  @override
  State<AddEvent> createState() => _AddEventState();
}

class _AddEventState extends State<AddEvent> {
  int selectedIndex = 0;
  String eventName="";
  String eventImage="";
  String? title="";
  String? description = "";
  DateTime? selectedDate;
  String formatDate ="";
  TimeOfDay? selectedTime;
  String formattedTime = "";
  var formKey = GlobalKey<FormState>();
  late EventListProvider eventsProvider;
  late UserProvider userProvider;
  @override
  Widget build(BuildContext context) {
    userProvider = Provider.of<UserProvider>(context);
    final textTheme = context.theme.textTheme;
    final isDark = context.watchTheme.isDarkMode();
    eventsProvider = context.read<EventListProvider>();
   final List<EventTypeTabModel> eventsList = [
        EventTypeTabModel(
          titleKey: "sport".tr(),
          icon: Icons.sports_soccer,
          image: isDark ?  AppAssets.sportDark : AppAssets.sportLight,
        ),
        EventTypeTabModel(
          titleKey: "birthday".tr(),
          icon: Icons.cake,
          image:  isDark ?  AppAssets.bdDark : AppAssets.bdLight,
        ),
        EventTypeTabModel(
          titleKey: "meeting".tr(),
          icon: Icons.meeting_room,
          image: isDark ?  AppAssets.meetingDark : AppAssets.meetingLight,
        ),
        EventTypeTabModel(
          titleKey: "book_club".tr(),
          icon: Icons.menu_book,
          image: isDark ?  AppAssets.bookClubDark : AppAssets.bookClubLight,
        ),
        EventTypeTabModel(
          titleKey: "exhibition".tr(),
          icon: Icons.museum,
          image: isDark ?  AppAssets.exhibitionDark : AppAssets.exhibitionLight,
        ),
    ];
    eventImage = eventsList[selectedIndex].image;
    eventName = eventsList[selectedIndex].titleKey;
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
        padding: EdgeInsets.symmetric(horizontal: context.w*0.04),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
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
                    overlayColor: WidgetStateProperty.all( AppColors.transparentColor,),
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
              CustomTextField(
                text: "event_title".tr(),
                filled: true,fillColor: isDark ? AppColors.transparentColor : AppColors.whiteColor,
                onChanging: (text) {
                  title = text;
                },
                  onValidtator: (text) {
                  if(text!.trim().isEmpty){
                      return "Please enter event title";
                  }
                  return null;//valid
                },
              ),
              Text("description".tr(),style: textTheme.titleSmall,),
              CustomTextField(
                text: "event_description".tr(),
                filled: true,fillColor: isDark ? AppColors.transparentColor : AppColors.whiteColor,
                maxLines: 4,
                 onChanging: (text) {
                  description = text;
                },
                onValidtator: (text) {
                  if(text!.trim().isEmpty){
                     return "Please enter event description";
                  }
                  return null;//valid
                },
              ),
              DateTimePicker(title: "event_date".tr(),icon: Icons.calendar_month_outlined, buttonTitle: selectedDate == null ? "choose_date".tr(): formatDate, onPressed:(){chooseDate();}),
              DateTimePicker(title: "event_time".tr(),icon: Icons.av_timer_outlined, buttonTitle: selectedTime == null? "choose_time".tr(): formattedTime,onPressed: (){chooseTime();},),
              elevatedButton(text: "Add Event", onPressed: (){addEvent();})
            ],
          ),
        ),
      ),
    );
  }

  Future<void> chooseDate() async {
        DateTime? pickedDate = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime.now(),
            lastDate: DateTime.now().add(const Duration(days: 365)),
          );

          if (pickedDate != null) {
            setState(() {
              selectedDate = pickedDate;
              formatDate = DateFormat('dd/MM/yyyy').format(pickedDate);
            });
          }
  }
  Future<void> chooseTime() async {
     TimeOfDay? pickedTime = await showTimePicker(
          context: context,
          initialTime: TimeOfDay.now(),
        );

        if (pickedTime != null) {
          setState(() {
            selectedTime = pickedTime;
            formattedTime = pickedTime.format(context);
          });
        }
  }
  void addEvent(){
    if(formKey.currentState?.validate()==true){
        EventModel event = EventModel(title: title!, description: description!, image: eventImage, type: eventName, date: selectedDate!, time: formattedTime);
        FirebaseUtils.addEventsToFireStore(event,userProvider.currentUser!.id).then((value){
            eventsProvider.getEventsFromFirBase(userProvider.currentUser!.id);
            ToastUtities.ToastMessage("Event Added!");
            Navigator.pop(context);
        });
        
        

    }
  }
}

