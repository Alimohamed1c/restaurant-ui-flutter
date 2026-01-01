import 'package:electronics_store/core/constants/app_colors.dart';
import 'package:electronics_store/features/auth/view/siginp_view.dart';
import 'package:electronics_store/features/auth/widgets/custom_button.dart';
import 'package:electronics_store/root.dart';
import 'package:electronics_store/shared/custom_text.dart';
import 'package:electronics_store/shared/custom_textfield.dart';
import 'package:electronics_store/shared/logo.dart';
import 'package:electronics_store/splash.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    TextEditingController passwordController = TextEditingController();
    final GlobalKey<FormState> formkey = GlobalKey();
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
        
            child: Form(
              key: formkey,
              child: Column(
                children: [
                  Gap(80),
                  Logo(),
                  CustomText(
                    text: "Delicious food",
                    color:AppColors.primary ,
                    size: 18,
                    weight: FontWeight.w600,
                  ),

                  Gap(20),

                  Expanded(
                    child: Container(
                    
                           padding: EdgeInsets.all(20),
                    
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      ),
                      color: AppColors.primary
                    ),
                    
                      child: ListView(
                        children: [
                          Column(
                            children: [
                              Gap(10),
                              CustomTextfield(
                                hint: "Email Address",
                                inaPassword: false,
                                controller: emailController,
                              ),
                              Gap(20),
                          
                              CustomTextfield(
                                hint: "Password",
                                inaPassword: true,
                                controller: passwordController,
                              ),
                              Gap(20),
                          
                              CustomAuthbtn(
                                textcolor: Colors.white,
                                color:AppColors.primary,
                                borcolor: Colors.white,
                                text: "Login",
                          
                                onTap: () {
                                  if (formkey.currentState!.validate()) {
                                    print("success Login");
                                  }
                                },
                              ),
                              Gap(20),
                          
                              CustomAuthbtn(
                                borcolor: AppColors.primary,
                          
                                textcolor: AppColors.primary,
                          
                                text: "Go To Sign Up ?",
                          
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (v) {
                                        return SiginpView();
                                      },
                                    ),
                                  );
                                },
                              ),

                          Gap(20),

                         GestureDetector(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (v){
                              return SplashView();
                            }));
                          },
                          child:  CustomText(text: "Continue as a guest  ?",color: Colors.white,weight: FontWeight.bold,size: 15,),
                         )

                        

                            ],
                          ),
                          Gap(70)
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
        
        ),
      ),
    );
  }
}
