import 'package:flutter/material.dart';
import 'package:spotify_ui/domain/app_colors.dart';
import 'package:spotify_ui/domain/app_routes.dart';
import 'package:spotify_ui/domain/ui_helper.dart';
import 'package:spotify_ui/ui/custom_widgets/my_circular_img_bg.dart';
import 'package:spotify_ui/ui/custom_widgets/my_custom_rounded_btn.dart';

class ChooseArtistPage extends StatefulWidget {
  @override
  State<ChooseArtistPage> createState() => _ChooseArtistPageState();
}

class _ChooseArtistPageState extends State<ChooseArtistPage> {
  List<int> selectedArtist = [];

  List<Map<String, dynamic>> mArtist = [
    {"imgPath": "assets/images/Members.png", "name": "Members"},
    {"imgPath": "assets/images/Member 2.png", "name": "Friends"},
    {"imgPath": "assets/images/Member 3.png", "name": "Infinitum"},
    {"imgPath": "assets/images/Members.png", "name": "Mixed"},
    {"imgPath": "assets/images/Member 2.png", "name": "Members"},
    {"imgPath": "assets/images/Member 2.png", "name": "Friends"},
    {"imgPath": "assets/images/Member 3.png", "name": "Infinitum"},
    {"imgPath": "assets/images/Member 4.png", "name": "Mixed"},
    {"imgPath": "assets/images/Members.png", "name": "Members"},
    {"imgPath": "assets/images/Member 2.png", "name": "Friends"},
    {"imgPath": "assets/images/Member 3.png", "name": "Infinitum"},
    {"imgPath": "assets/images/Member 4.png", "name": "Mixed"},
    {"imgPath": "assets/images/Members.png", "name": "Members"},
    {"imgPath": "assets/images/Member 2.png", "name": "Friends"},
    {"imgPath": "assets/images/Member 3.png", "name": "Infinitum"},
    {"imgPath": "assets/images/Member 4.png", "name": "Mixed"},
    {"imgPath": "assets/images/Members.png", "name": "Members"},
    {"imgPath": "assets/images/Member 2.png", "name": "Friends"},
    {"imgPath": "assets/images/Member 3.png", "name": "Infinitum"},
    {"imgPath": "assets/images/Member 4.png", "name": "Mixed"},
    {"imgPath": "assets/images/Member 2.png", "name": "Friends"},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.blackColor,

        body: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 300,
                child: Text(
                  "Choose 3 or more artists you like.",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 21),

              SizedBox(
                height: 50,
                child: TextField(decoration: getSearchTextFieldDecoration()),
              ),

              SizedBox(height: 21),

              Expanded(
                child: Stack(
                  children: [
                    GridView.builder(
                      itemCount: mArtist.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 11,
                        crossAxisSpacing: 11,
                        childAspectRatio: 9 / 10,
                      ),
                      itemBuilder: (_, index) {
                        return InkWell(
                          onTap: () {
                            if (!selectedArtist.contains(index)) {
                              selectedArtist.add(index);
                              setState(() {});
                            } else {
                              selectedArtist.remove(index);
                              setState(() {});
                            }
                          },
                          child: Column(
                            children: [
                              MyCircularImgBg(
                                imgPath: mArtist[index]['imgPath'],
                                isSelected: selectedArtist.contains(index),
                              ),
                              SizedBox(height: 10),
                              Text(
                                mArtist[index]['name'],
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        width: double.infinity,
                        height: 180,
                        child: selectedArtist.length >= 3
                            ? Center(
                                child: MyCustomRoundedBtn(
                                  onTap: () {
                                    Navigator.pushNamed(context, AppRoutes.choose_podcast_page);
                                  },
                                  text: "Next",
                                  mWidth: 100,
                                ),
                              )
                            : Container(),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            stops: [0.05, 0.8],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withOpacity(0.7),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
