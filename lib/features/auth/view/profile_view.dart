import 'package:electronics_store/core/constants/app_colors.dart';
import 'package:electronics_store/features/auth/widgets/custom_user_txt_filed.dart';
import 'package:electronics_store/shared/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _neme = TextEditingController();
  final TextEditingController _address = TextEditingController();

  @override
  void initState() {
    _neme.text = 'Ali mohamed';
    _email.text = 'AlimohamedBrins@gmail.com';
    _address.text = '20 Egipt';

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Icon(Icons.arrow_back, color: Colors.white),
        ),

        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.settings, color: Colors.white, size: 27),
          ),
        ],
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),

        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: ListView(

            children: [
              Column(
                children: [
                  Gap(10),
                  Center(
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage("images/icon2.jpg"),
                          fit: BoxFit.cover,
                        ),
                        border: Border.all(width: 5, color: Colors.white),
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.grey,
                      ),
                    ),
                  ),

                  Gap(20),

                  CustomUserTxtFiled(label: "Neme", controller: _neme),
                  Gap(15),
                  CustomUserTxtFiled(label: "Email", controller: _email),
                  Gap(15),
                  CustomUserTxtFiled(label: "address", controller: _address),
                  Gap(15),
                  Divider(),

                  ListTile(
                    onTap: () {},
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(15),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 5,
                      horizontal: 14,
                    ),
                    tileColor: Colors.white,
                    leading: Image.asset("images/visa.png", width: 80),
                    title: CustomText(
                      text: " Debit card ",
                      color: Colors.black,
                    ),
                    subtitle: CustomText(
                      text: " **** ***** 9585 ",
                      color: Colors.grey,
                    ),
                    trailing: CustomText(
                      text: " Default ",
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              Gap(150),
            ],
          ),
        ),
      ),

      bottomSheet: Container(
        height: 70,
      decoration: BoxDecoration(

          boxShadow: [
            BoxShadow(
              color: Colors.grey,
              blurRadius: 15,
              offset: Offset(0, 1)
            )
          ],
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(0),
            topRight: Radius.circular(0),
          ),
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            //Edit
            Container(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  CustomText(text: "Edit profile", color: Colors.white),
                  Gap(5),
                  Icon(Icons.mode_edit_outline_sharp, color: Colors.white),
                ],
              ),
            ),

            Container(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.primary),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  CustomText(text: "Logout", color: Colors.black),
                  Gap(5),
                  Icon(Icons.output_outlined, color: Colors.black),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
