import 'package:easy_localization/easy_localization.dart';
import 'package:evently/models.dart/event_modal.dart';
import 'package:evently/models.dart/eventtype.dart';
import 'package:evently/providers/event_list_provider.dart';
import 'package:evently/providers/user_provider.dart';
import 'package:evently/utities/app_assets.dart';
import 'package:evently/utities/app_colors.dart';
import 'package:evently/utities/conext_extentions.dart';
import 'package:evently/widgets/custom_text_field.dart';
import 'package:evently/widgets/date_time_picker.dart';
import 'package:evently/widgets/eleveated_button.dart';
import 'package:evently/widgets/tab_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UpdateEventScreen extends StatefulWidget {
  final EventModel event;

  const UpdateEventScreen({
    super.key,
    required this.event,
  });

  @override
  State<UpdateEventScreen> createState() => _UpdateEventScreenState();
}

class _UpdateEventScreenState extends State<UpdateEventScreen> {
  int selectedIndex = 0;

  String eventName = "";
  String eventImage = "";

  String? title;
  String? description;

  DateTime? selectedDate;
  String formatDate = "";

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
    title ??= widget.event.title;
    description ??= widget.event.description;
    selectedDate ??= widget.event.date;
    formattedTime = formattedTime.isEmpty ? widget.event.time : formattedTime;
    formatDate = selectedDate == null
        ? ""
        : DateFormat('dd/MM/yyyy').format(selectedDate!);
    final List<EventTypeTabModel> eventsList = [
      EventTypeTabModel(
        titleKey: "sport",
        icon: Icons.sports_soccer,
        image: isDark ? AppAssets.sportDark : AppAssets.sportLight,
      ),
      EventTypeTabModel(
        titleKey: "birthday",
        icon: Icons.cake,
        image: isDark ? AppAssets.bdDark : AppAssets.bdLight,
      ),
      EventTypeTabModel(
        titleKey: "meeting",
        icon: Icons.meeting_room,
        image: isDark ? AppAssets.meetingDark : AppAssets.meetingLight,
      ),
      EventTypeTabModel(
        titleKey: "book_club",
        icon: Icons.menu_book,
        image: isDark ? AppAssets.bookClubDark : AppAssets.bookClubLight,
      ),
      EventTypeTabModel(
        titleKey: "exhibition",
        icon: Icons.museum,
        image: isDark ? AppAssets.exhibitionDark : AppAssets.exhibitionLight,
      ),
    ];
    eventImage = eventsList[selectedIndex].image;
    eventName = eventsList[selectedIndex].titleKey;
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: context.theme.scaffoldBackgroundColor,
        centerTitle: true,
        title: Text("update_event".tr(), style: textTheme.titleLarge),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: context.w * 0.04),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: context.h * 0.25,
                  margin: EdgeInsets.only(bottom: context.h * 0.02),

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),

                    image: DecorationImage(
                      fit: BoxFit.fill,
                      image: AssetImage(eventImage),
                    ),

                    border: Border.all(
                      color: isDark
                          ? AppColors.blueColor
                          : AppColors.lightGreyColor,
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
                Text("title".tr(), style: textTheme.titleSmall),
                CustomTextField(
                  
                  text: title ?? "",
                  filled: true,
                  fillColor:
                      isDark ? Colors.transparent : Colors.white,
                  onChanging: (text) {
                    title = text;
                  },
                ),

                SizedBox(height: context.h * 0.02),
                Text("description".tr(), style: textTheme.titleSmall),
                CustomTextField(
                  text: description ?? "",
                  maxLines: 4,
                  filled: true,
                  fillColor:
                      isDark ? Colors.transparent : Colors.white,
                  onChanging: (text) {
                    description = text;
                  },
                ),

                SizedBox(height: context.h * 0.02),
                DateTimePicker(
                  title: "event_date".tr(),
                  icon: Icons.calendar_month_outlined,

                  buttonTitle: selectedDate == null
                      ? "choose_date".tr()
                      : formatDate,

                  onPressed: chooseDate,
                ),

                SizedBox(height: context.h * 0.02),
                DateTimePicker(
                  title: "event_time".tr(),
                  icon: Icons.av_timer_outlined,

                  buttonTitle: formattedTime,

                  onPressed: chooseTime,
                ),

                SizedBox(height: context.h * 0.04),
                elevatedButton(
                  text: "Update Event",

                  onPressed: () {
                    updateEvent();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> chooseDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
        formatDate =
            DateFormat('dd/MM/yyyy').format(picked);
      });
    }
  }

  Future<void> chooseTime() async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        formattedTime = picked.format(context);
      });
    }
  }

  void updateEvent() {
    if (formKey.currentState?.validate() == true) {
      EventModel updatedEvent = EventModel(
        id: widget.event.id,
        title: title!,
        description: description!,
        image: eventImage,
        type: eventName,
        date: selectedDate!,
        time: formattedTime,
      );
      eventsProvider.updateEvent(updatedEvent,userProvider.currentUser!.id);
      Navigator.pop(context);
    }
  }
}
