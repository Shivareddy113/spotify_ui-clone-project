import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MyLibraryLikedWidget extends StatelessWidget {
  bool isLeadingGradient;
  List<Color>? mGradientColors;
  Color? mSolidColor;
  IconData mLeadingIcon;
  Color mLeadingIconColor;
  String mTitle;
  String mSubTitle;

  MyLibraryLikedWidget({
    this.isLeadingGradient = false,
    this.mGradientColors,
    this.mSolidColor,
    this.mLeadingIcon = Icons.favorite,
    this.mLeadingIconColor = Colors.white,
    required this.mTitle,
    required this.mSubTitle,
  });
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 60,
        height: 60,
        child: Icon(mLeadingIcon, color: mLeadingIconColor),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: mSolidColor ?? Color(0XFF5E3B7A),
          gradient: isLeadingGradient
              ? LinearGradient(
                  colors:
                      mGradientColors ??
                      [Color(0xff4A39EA), Color(0xff868AE1), Color(0xffB9D4DB)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
        ),
      ),
      title: Text(
        mTitle,
        style: TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitleTextStyle: TextStyle(color: Colors.grey,fontSize: 12),
      subtitle: Row(
        children: [SvgPicture.asset("assets/svg/ic_pin.svg"),
        SizedBox(width: 5,),
        Text(mSubTitle)],

      ),

    );
  }
}
