import 'package:electronics_store/core/constants/app_colors.dart';
import 'package:electronics_store/features/auth/view/login_view.dart';
import 'package:electronics_store/features/auth/widgets/custom_button.dart';
import 'package:electronics_store/shared/custom_text.dart';
import 'package:electronics_store/shared/custom_textfield.dart';
import 'package:electronics_store/shared/logo.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SiginpView extends StatelessWidget {
  const SiginpView({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController nameCotroller = TextEditingController();
    TextEditingController emailCotroller = TextEditingController();

    TextEditingController passController = TextEditingController();

    final GlobalKey<FormState> formkey = GlobalKey();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Form(
          key: formkey,
          child: Column(
            children: [
              Gap(60),
              Logo(),

              Gap(10),

              CustomText(
                color:  AppColors.primary,
                text: "Delicious food",
                size: 20,
                weight: FontWeight.w700,
              ),

              Gap(10),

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
                            hint: "Name",
                            inaPassword: false,
                      
                            controller: nameCotroller,
                          ),
                          Gap(15),
                      
                          CustomTextfield(
                            hint: "Email Address",
                            inaPassword: false,
                            controller: emailCotroller,
                          ),
                          Gap(15),
                      
                          CustomTextfield(
                            hint: "password",
                            inaPassword: true,
                            controller: passController,
                          ),
                          Gap(20),
                      
                          CustomAuthbtn(
                            borcolor: Colors.white,
                           color: AppColors.primary ,
                            textcolor: Colors.white,
                            
                            text: "Sign Up",
                            
                      
                            onTap: () {
                              if (formkey.currentState!.validate()) {
                                print("success Sign Up");
                              }
                            },
                          ),
                      
                          Gap(15),
                      
                          CustomAuthbtn(
                            borcolor: AppColors.primary,
                          
                            textcolor: AppColors.primary,
                            
                            text: "Go To login ?",
                          
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (v){
                              return LoginView();
                            }));
                          },),
                          Gap(50)
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
