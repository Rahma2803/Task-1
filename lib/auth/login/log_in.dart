import 'package:easy_localization/easy_localization.dart';
import 'package:evently/firebase_utils.dart';
import 'package:evently/providers/event_list_provider.dart';
import 'package:evently/providers/user_provider.dart';
import 'package:evently/utities/app_assets.dart';
import 'package:evently/utities/app_colors.dart';
import 'package:evently/utities/app_routes.dart';
import 'package:evently/utities/conext_extentions.dart';
import 'package:evently/utities/dialog_utils.dart';
import 'package:evently/widgets/custom_text_field.dart';
import 'package:evently/widgets/eleveated_button.dart';
import 'package:evently/widgets/social_media_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';


class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});

  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {
  TextEditingController emailController=TextEditingController();

  TextEditingController passwordController=TextEditingController();

  var formKey = GlobalKey<FormState>();

  bool isPasswordHidden = true;

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = context.watchTheme.isDarkMode();
    final textTheme = context.theme.textTheme;
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: context.theme.scaffoldBackgroundColor,
        leading: null,
        title:isDarkMode
                  ? ColorFiltered(
                      colorFilter: const ColorFilter.mode(
                        AppColors.blueColor,
                        BlendMode.srcIn,
                      ),
                      child: Image.asset(AppAssets.title),
                    )
                  : Image.asset(AppAssets.title),
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: context.h*0.04, horizontal: context.w*0.04),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: context.h*0.03,
            children: [
               Text("login_to_your_account".tr(),style: textTheme.headlineLarge,),
               CustomTextField(
                controller: emailController,
                filled: isDarkMode ? false :true,
                fillColor: AppColors.whiteColor,
                text: "enter_your_email".tr(),
                keyBoardType: TextInputType.emailAddress,
                prefix: Icon(Icons.mail_outline_rounded, size: 24, color: AppColors.greyColor,),
                 onValidtator: (text) {
                  if (text == null || text.trim().isEmpty) {
                    return 'please_enter_email'.tr();
                  }
                  final bool emailValid = RegExp(  r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'
                   ).hasMatch(emailController.text);
                  if (!emailValid) {
                    return 'please_enter_valid_email'.tr();  
                  }
                  return null;
                },
                ),
               CustomTextField(
                obsecureText: isPasswordHidden,
                keyBoardType: TextInputType.number,
                controller: passwordController,
                filled: isDarkMode ? false :true,
                fillColor: AppColors.whiteColor,
                text: "enter_your_password".tr(),
                prefix: Icon(Icons.lock_outline_rounded, size: 24, color: AppColors.greyColor,),
                suffix: IconButton(icon: Icon(isPasswordHidden ?  Icons.visibility_off : Icons.visibility, size: 24, color: AppColors.greyColor,),onPressed: () {
                    isPasswordHidden = !isPasswordHidden;
                    setState(() {
                      
                    });
                },),
                onValidtator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return 'please_enter_password'.tr();
                    }
                    if (text.length < 6) {
                      return 'password_should_be_at_least_6_char'.tr();
                    }
                    return null;
                },
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {
                        
                      },
                      style: TextButton.styleFrom(
                          textStyle: const TextStyle(
                            decoration: TextDecoration.underline, 
                          ),
                        ),
                      child: Text("forget_password_?".tr(),
                      style: textTheme.labelMedium?.copyWith(
                        decoration: TextDecoration.underline,
                        decorationColor: context.isDarkMode
                            ? AppColors.blueColor
                            : AppColors.darkBlueColor,
                        decorationThickness: 3,
                        ),
                      ),     
                    ),
                  ],
                ),
               elevatedButton(text: "logIn".tr(), onPressed:(){
                  logIn();
                  Navigator.of(context).pushNamed(AppRoutes.HomeRouteName);
               }),
               Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don’t_have_an_account_?".tr(),style: textTheme.bodyMedium,),
                  TextButton(
                  onPressed: () {
                    Navigator.of(context).pushNamed(AppRoutes.signUpRouteName);
                  },
                  child: Text("sign_up".tr(),style: textTheme.labelMedium?.copyWith(decoration: TextDecoration.underline)),
                 ),
                ],
               ),
               SocialMediaelevatedButton(text: "log_in_with_google".tr(), onPressed: (){})
            ],
          ),
        )
      )
    );
  }

  void logIn() async{
     if(formKey.currentState?.validate()==true){
          DialogUtils.showLoading(context: context,loadingMessage: "Loading....");
            try {
                final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
                  email: emailController.text.trim(),
                  password: passwordController.text.trim(),
                );
                var user = await FirebaseUtils.readUserFromFireStore(credential.user?.uid??"");
                if(user == null){
                  return;
                }
                var userProvider = Provider.of<UserProvider>(context,listen:false);
                userProvider.updateUser(user);
                var eventsProvider = Provider.of<EventListProvider>(context,listen: false);
                eventsProvider.changeIndex(0, eventsProvider.eventsList, userProvider.currentUser!.id);
                eventsProvider.getFavEvents(userProvider.currentUser!.id);
                DialogUtils.hideLoading(context: context);
                DialogUtils.showMessage(context: context,message: "login_success".tr());
              } on FirebaseAuthException catch (e) {
                DialogUtils.hideLoading(context: context);
                String errorMessage = "login_failed".tr();
                if (e.code == 'user-not-found') {
                  errorMessage = "no_user_found".tr();
                } 
                else if (e.code == 'wrong-password') {
                  errorMessage = "wrong_password".tr();
                } 
                else if (e.code == 'invalid-email') {
                  errorMessage = "invalid_email".tr();
                }
                DialogUtils.showMessage( context: context,
                  message: errorMessage,
                  title: "error".tr(),
                  posActionName: "try_again".tr(),
                  negActionName: "cancel".tr(),
                  posAction: () {
                    Navigator.pop(context); 
                  },
                  negAction: () {
                    Navigator.pop(context); 
                  },
                );
              } catch (e) {
                DialogUtils.hideLoading(context: context);
                DialogUtils.showMessage(
                  context: context,
                  message: "something_went_wrong".tr(),
                  title: "error".tr(),
                  posActionName: "ok".tr(),
                  posAction: () {
                    Navigator.pop(context); 
                  },
                );
              }
       }
  }
}