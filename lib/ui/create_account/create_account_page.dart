import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:spotify_ui/domain/app_colors.dart';
import 'package:spotify_ui/domain/app_routes.dart';
import 'package:spotify_ui/domain/ui_helper.dart';
import 'package:spotify_ui/ui/custom_widgets/my_custom_rounded_btn.dart';

class CreateAccountPage extends StatefulWidget {
  @override
  State<CreateAccountPage> createState() => _CreateAccountPageState();
}

class _CreateAccountPageState extends State<CreateAccountPage> {
  int selectedIndex = 0;

  List<Widget> allPages = [];

  bool isPP1Selected = false;
  bool isPP2Selected = false;
  @override
  @override
  void initState() {
    super.initState();
    allPages = [stepOneUi(), stepTwoUi(), stepThreeUi(), stepFourUi()];
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      appBar: AppBar(
        backgroundColor: AppColors.blackColor,
        centerTitle: true,
        title: Text(
          "Create account",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        leading: InkWell(
          onTap: () {
            if (selectedIndex > 0) {
              selectedIndex--;
              setState(() {});
            } else {
              Navigator.pop(context);
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: SvgPicture.asset("assets/svg/left.svg", color: Colors.white),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(11.0),
        child: Column(
          children: [
            allPages[selectedIndex],
            SizedBox(height: 21),
            Padding(
              padding: EdgeInsets.only(bottom: selectedIndex < 3 ? 0 : 50),
              child: MyCustomRoundedBtn(
                mWidth: selectedIndex < 3 ? 100 : 180,
                text: selectedIndex < 3 ? "Next" : "Create Account",
                onTap: () {
                  if (selectedIndex < 3) {
                    selectedIndex++;
                    setState(() {});
                  } else {
                    Navigator.pushNamed(context, AppRoutes.choose_artist_page);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget stepOneUi() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        ' What\'s your email?',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 25,
        ),
        textAlign: TextAlign.center,
      ),
      SizedBox(height: 11),
      TextField(
        style: TextStyle(color: Colors.white),
        cursorColor: Colors.white,

        decoration: getCreateAccTextFieldDecoration(),
      ),
      SizedBox(height: 11),

      Text(
        ' You will need to confirm this later.',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 11,
        ),
        textAlign: TextAlign.center,
      ),
    ],
  );

  Widget stepTwoUi() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        ' Create a password',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 25,
        ),
        textAlign: TextAlign.center,
      ),

      SizedBox(height: 11),
      TextField(
        style: TextStyle(color: Colors.white),
        cursorColor: Colors.white,

        decoration: getCreateAccTextFieldDecoration(),
      ),
      SizedBox(height: 11),

      Text(
        ' Use atleast 8 characters.',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 11,
        ),
        textAlign: TextAlign.center,
      ),
    ],
  );

  Widget stepThreeUi() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        ' What\'s your gender?',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 25,
        ),
      ),
      SizedBox(height: 11),
      Wrap(
        runAlignment: WrapAlignment.spaceEvenly,
        runSpacing: 11,
        spacing: 11,
        children: [
          MyCustomRoundedBtn(
            mWidth: 100,
            mHeight: 40,
            isOutlined: true,
            textColor: Colors.white,
            text: "Male",
            bgColor: AppColors.primaryColor,
            onTap: () {},
          ),
          MyCustomRoundedBtn(
            mWidth: 100,
            mHeight: 40,
            isOutlined: true,
            textColor: Colors.white,
            text: "Female",
            bgColor: AppColors.primaryColor,
            onTap: () {},
          ),
          MyCustomRoundedBtn(
            mWidth: 100,
            mHeight: 40,
            isOutlined: true,
            textColor: Colors.white,
            text: "Other",
            bgColor: AppColors.primaryColor,
            onTap: () {},
          ),
          MyCustomRoundedBtn(
            mWidth: 200,
            mHeight: 40,
            isOutlined: true,
            textColor: Colors.white,
            text: "Not prefer to say",
            bgColor: AppColors.primaryColor,
            onTap: () {},
          ),
        ],
      ),
    ],
  );

  Widget stepFourUi() => Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          ' What\'s your name?',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 25,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 11),
        TextField(
          style: TextStyle(color: Colors.white),
          cursorColor: Colors.white,

          decoration: getCreateAccTextFieldDecoration(),
        ),
        SizedBox(height: 11),

        Text(
          ' This appears on your spotify profile.',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 11,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 21),

        Divider(color: AppColors.greyColor, height: 1),
        SizedBox(height: 21),

        Text(
          ' By tapping on "Create account", you agree tot he spotify Terms of Use.',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 10,
          ),
        ),
        SizedBox(height: 21),
        Text(
          ' Terms of Use',
          style: TextStyle(
            color: AppColors.primaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 11,
          ),
        ),
        SizedBox(height: 21),
        Text(
          ' To learn more about Spotify collect, uses, shares and protects your  ',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 10,
          ),
        ),
        Text(
          ' personal data. Please see the Spotify Privacy Policy. ',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 10,
          ),
        ),
        SizedBox(height: 21),
        Text(
          ' Privacy Policy',
          style: TextStyle(
            color: AppColors.primaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 11,
          ),
        ),
        RadioListTile.adaptive(
          controlAffinity: ListTileControlAffinity.trailing,
          title: Text(
            ' Please send me news and offers from Spotify.',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 11,
            ),
          ),
          value: isPP1Selected,
          groupValue: false,
          onChanged: (value) {
            isPP1Selected =value!;
            setState(() {});
          },
        ),
        RadioListTile.adaptive(
          controlAffinity: ListTileControlAffinity.trailing,
          title: Text(
            ' Share my registration data with Spotify’s content providers for marketing purposes.',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 11,
            ),
          ),
          value: isPP2Selected,
          groupValue: false,
          onChanged: (value) {
            isPP2Selected=
            value!;
            setState(() {});
          },
        ),
      ],
    ),
  );
}
