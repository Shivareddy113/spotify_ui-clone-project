import 'dart:math';
import 'package:flutter/material.dart';
import 'package:spotify_ui/domain/app_colors.dart';
import 'package:spotify_ui/domain/ui_helper.dart';
import 'package:spotify_ui/ui/custom_widgets/my_rounded_img_card.dart';
import 'package:spotify_ui/ui/dashboard/dashboard_page.dart';

import '../../domain/app_routes.dart';
import '../custom_widgets/my_custom_rounded_btn.dart';

class ChoosePodcastPage extends StatefulWidget {
  @override
  State<ChoosePodcastPage> createState() => _ChooseArtistPageState();
}

class _ChooseArtistPageState extends State<ChoosePodcastPage> {
  List<List<Map<String, dynamic>>> mPodcast = [
    [
      {
        "imgPath": "assets/images/Members.png",
        "name": "Members",
        "isBlackBg": true,
        "isSpotifyOriginal": true,
      },
      {
        "imgPath": "assets/images/Member 2.png",
        "name": "Friends",
        "isBlackBg": true,
        "isSpotifyOriginal": true,
      },
      {"imgPath": "assets/images/Member 2.png", "name": "more in True crime"},
    ],
    [
      {
        "imgPath": "assets/images/Members.png",
        "name": "Members",
        "isBlackBg": false,
        "isSpotifyOriginal": true,
      },
      {
        "imgPath": "assets/images/Member 2.png",
        "name": "Friends",
        "isBlackBg": false,
        "isSpotifyOriginal": true,
      },
      {"imgPath": "assets/images/Member 2.png", "name": "More in Comedy"},
    ],
    [
      {
        "imgPath": "assets/images/Members.png",
        "name": "Members",
        "isBlackBg": true,
        "isSpotifyOriginal": true,
      },
      {
        "imgPath": "assets/images/Member 2.png",
        "name": "Friends",
        "isBlackBg": false,
        "isSpotifyOriginal": true,
      },
      {"imgPath": "assets/images/Member 2.png", "name": "More in Stories"},
    ],
    [
      {
        "imgPath": "assets/images/Members.png",
        "name": "Members",
        "isBlackBg": false,
        "isSpotifyOriginal": true,
      },
      {
        "imgPath": "assets/images/Member 2.png",
        "name": "Friends",
        "isBlackBg": true,
        "isSpotifyOriginal": true,
      },
      {
        "imgPath": "assets/images/Member 2.png",
        "name": "More in Relationships",
      },
    ],
    [
      {
        "imgPath": "assets/images/Members.png",
        "name": "Members",
        "isBlackBg": false,
        "isSpotifyOriginal": true,
      },
      {
        "imgPath": "assets/images/Member 2.png",
        "name": "Friends",
        "isBlackBg": false,
        "isSpotifyOriginal": false,
      },
      {"imgPath": "assets/images/Member 2.png", "name": "More in sports"},
    ],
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
                  "Now choose some podcasts.",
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
                    ListView.builder(
                      itemCount: mPodcast.length,
                      itemBuilder: (_, index) {
                        return Container(
                          padding: EdgeInsets.only(bottom: 11),
                          height: 170,
                          child: ListView.builder(
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            itemCount: mPodcast[index].length,

                            itemBuilder: (_, childIndex) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 16.0),
                                child: Column(
                                  children: [
                                    childIndex == 2
                                        ? Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 11.0,
                                            ),
                                            child: Container(
                                              width: 120,
                                              height: 120,
                                              child: Center(
                                                child: Text(
                                                  mPodcast[index][childIndex]['name'],
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 15,
                                                  ),
                                                  textAlign: TextAlign.center,
                                                ),
                                              ),

                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(11),
                                                color:
                                                    Colors.primaries[Random()
                                                        .nextInt(
                                                          Colors
                                                              .primaries
                                                              .length,
                                                        )],
                                              ),
                                            ),
                                          )
                                        : MyRoundedImgCard(
                                            mWidth: 120,
                                            mHeight: 120,

                                            imgPath:
                                                mPodcast[index][childIndex]['imgPath'],
                                            isBlackBg:
                                                mPodcast[index][childIndex]['isBlackBg'],
                                            isSpotifyOrigial:
                                                mPodcast[index][childIndex]['isSpotifyOriginal'],
                                          ),
                                    SizedBox(height: 10),
                                    Text(
                                      mPodcast[index][childIndex]['name'],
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
                        );
                      },
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        width: double.infinity,
                        height: 180,

                        child: Container(
                          child: Center(
                            child: MyCustomRoundedBtn(
                              onTap: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => DashBoardPage(),
                                  ),
                                );
                              },
                              text: "Done",
                              mWidth: 100,
                            ),
                          ),
                        ),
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
