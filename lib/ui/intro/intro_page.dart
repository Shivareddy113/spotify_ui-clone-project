import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:spotify_ui/domain/app_colors.dart';
import 'package:spotify_ui/domain/app_routes.dart';
import 'package:spotify_ui/ui/custom_widgets/my_custom_rounded_btn.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFF1B1A1C),
      body: Stack(
        children: [
          Image.asset("assets/images/intro_page_img_1.png"),
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
                gradient: LinearGradient
                  (begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.blackColor.withOpacity(0.5),
                      AppColors.blackColor
                    ]
                )
            ),
          ),
          bottomLoginUI(context)
        ],

      ),
    );
  }
  Widget bottomLoginUI(BuildContext context)=> Container(
    width: double.infinity,
    padding: EdgeInsets.only(bottom: 34),
    child: Column(

      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.center,

      children: [
        SvgPicture.asset("assets/logo/Logo.svg", width: 50, height: 50),
        SizedBox(height: 11),
        Text(
          "Millions of Songs.\n Free on Spotify.",
          style: TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),

        SizedBox(height: 11),
        MyCustomRoundedBtn(
          text: "Sign up free",
          bgColor: AppColors.primaryColor,
          onTap: () {
            Navigator.pushNamed(context, AppRoutes.create_account_page);
          },
        ),

        SizedBox(height: 13),
        MyCustomRoundedBtn(
          isOutlined: true,
          mIconPath: "assets/logo/Component 37.svg",
          text: "Continue with Google",
          textColor: Colors.white,
          bgColor: AppColors.primaryColor,
          onTap: () {},
        ),

        SizedBox(height: 13),
        MyCustomRoundedBtn(
          isOutlined: true,
          mIconPath: "assets/logo/facebook.svg",
          text: "Continue with facebook",
          textColor: Colors.white,
          bgColor: AppColors.primaryColor,
          onTap: () {},
        ),

        SizedBox(height: 13),
        MyCustomRoundedBtn(
          isOutlined: true,
          mIconPath: "assets/logo/Vector.svg",
          text: "Continue with Apple",
          textColor: Colors.white,
          bgColor: AppColors.primaryColor,
          onTap: () {},
        ),
        TextButton(
          onPressed: () {},
          child: Text(
            'Login',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ],
    ),
  );
}
