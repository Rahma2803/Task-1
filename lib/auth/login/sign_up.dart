import 'package:easy_localization/easy_localization.dart';
import 'package:evently/firebase_utils.dart';
import 'package:evently/models.dart/user.dart';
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
import 'package:google_sign_in/google_sign_in.dart';



class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  TextEditingController emailController=TextEditingController();
  TextEditingController passwordController=TextEditingController();
  TextEditingController nameController=TextEditingController();
  TextEditingController rePasswordController=TextEditingController();
  bool isPasswordHidden = true;
  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = context.watchTheme.isDarkMode();
    final textTheme = context.theme.textTheme;
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: context.theme.scaffoldBackgroundColor,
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
        leading: null,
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
               Text("create_your_account".tr(),style: textTheme.headlineLarge,),
               CustomTextField(
                filled: isDarkMode ? false :true,
                fillColor: AppColors.whiteColor,
                text: "enter_your_name".tr(),
                prefix: Icon(Icons.person_outline_rounded, size: 24, color: AppColors.greyColor,),
                controller: nameController,
                onValidtator: (text) {
                  if (text == null || text.trim().isEmpty) {
                    return 'please_enter_name'.tr();
                  }
                  return null;
                },
                ),
               CustomTextField(
                filled: isDarkMode ? false :true,
                fillColor: AppColors.whiteColor,
                text: "enter_your_email".tr(),
                keyBoardType: TextInputType.emailAddress,
                prefix: Icon(Icons.mail_outline_rounded, size: 24, color: AppColors.greyColor,),
                controller: emailController,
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
                filled: isDarkMode ? false :true,
                fillColor: AppColors.whiteColor,
                text: "enter_your_password".tr(),
                obsecureText: true,
                keyBoardType: TextInputType.number,
                prefix: Icon(Icons.lock_outline_rounded, size: 24, color: AppColors.greyColor,),
                suffix: IconButton(icon: Icon(isPasswordHidden ?  Icons.visibility_off : Icons.visibility, size: 24, color: AppColors.greyColor,),onPressed: () {
                    isPasswordHidden = !isPasswordHidden;
                    setState(() {
                      
                    });
                },),
                controller: passwordController,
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
                CustomTextField(
                filled: isDarkMode ? false :true,
                fillColor: AppColors.whiteColor,
                text: "confirm_your_password".tr(),
                obsecureText: true,
                keyBoardType: TextInputType.number,
                prefix: Icon(Icons.lock_outline_rounded, size: 24, color: AppColors.greyColor,),
                suffix: IconButton(icon: Icon(isPasswordHidden ?  Icons.visibility_off : Icons.visibility, size: 24, color: AppColors.greyColor,),onPressed: () {
                    isPasswordHidden = !isPasswordHidden;
                    setState(() {
                      
                    });
                },),
                controller: rePasswordController,
                 onValidtator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return 'please_confirm_password'.tr();
                    }
                    if (passwordController.text!=text) {
                      return 'passwords_arenot_matching'.tr();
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
               elevatedButton(text: "signup".tr(), onPressed:(){
                 register();
                 Navigator.of(context).pushNamed(AppRoutes.HomeRouteName);
               }),
               Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Aready_have_an_account_?".tr(),style: textTheme.bodyMedium,),
                  TextButton(
                  onPressed: () {
                     Navigator.of(context).pushNamed(AppRoutes.logInRouteName);
                  },
                  child: Text("log_in".tr(),style: textTheme.labelMedium?.copyWith(decoration: TextDecoration.underline)),
                 ),
                ],
               ),
               SocialMediaelevatedButton(text: "sign_uo_with_google".tr(), onPressed: (){
                signInWithGoogle();
               })
            ],
          ),
        )
      )
    );
  }

  void register() async{
       if(formKey.currentState?.validate()==true){
        DialogUtils.showLoading(context: context,loadingMessage: "Loading....");
           try {
            final credential =
              await FirebaseAuth.instance.createUserWithEmailAndPassword(
              email: emailController.text,
              password: passwordController.text,
            );
            MyUser user = MyUser(id: credential.user?.uid??"", email: emailController.text, name: nameController.text);
            await FirebaseUtils.addUsersToFireStore(user);
            var userProvider = Provider.of<UserProvider>(context,listen:false);
            userProvider.updateUser(user);
            var eventsProvider = Provider.of<EventListProvider>(context,listen: false);
            eventsProvider.changeIndex(0, eventsProvider.eventsList, userProvider.currentUser!.id);
            eventsProvider.getFavEvents(userProvider.currentUser!.id);
            DialogUtils.hideLoading(context: context);
            DialogUtils.showMessage(context: context, message: "Regester Successfully".tr());
          } on FirebaseAuthException catch (e) {
            DialogUtils.hideLoading(context: context);
            DialogUtils.showMessage(
              context: context,
              message: e.message ?? "registration_failed".tr(),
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
          }
       }
  }
  Future<void> signInWithGoogle() async {
      try {
        final GoogleAuthProvider googleProvider = GoogleAuthProvider();
        await FirebaseAuth.instance.signInWithPopup(googleProvider);
      } catch (e) {
        print(e);
      }
   }
}