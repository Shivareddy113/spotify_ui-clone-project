import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:spotify_ui/domain/app_colors.dart';

class HomeBottomNavPage extends StatelessWidget {
  List<Map<String, dynamic>> mRecentlyPlayedList = [
    {"imgPath": "assets/1st row/1st.png", "name": "1(Remastered)"},
    {"imgPath": "assets/1st row/2nd.png", "name": "Lana Del Rey"},
    {"imgPath": "assets/1st row/4th.png", "name": "Marvin Gaye"},
    {"imgPath": "assets/1st row/3rd.png", "name": "Indie Pop"},
  ];

  List<Map<String, dynamic>> mTopSongs = [
    {"imgPath": "assets/3rd row/photo.png", "name": "Your Top Songs 2025"},
    {"imgPath": "assets/3rd row/photo1.png", "name": "Your Artists Revealed"},
  ];

  List<Map<String, dynamic>> mEdictorsPicksList = [
    {
      "imgPath": "assets/4th row/Screen Shot 2021-12-07 at 14.22 1.png",
      "name": "Ed Sheeran, Big Sean,\njuice WRLD, Post Malone",
    },
    {
      "imgPath": "assets/4th row/Screen Shot 2021-12-07 at 14.27 1.png",
      "name": "Mitksi, Tame Impala,\nGlass Animals, Charli XCX",
    },
    {
      "imgPath": "assets/4th row/Screen Shot 2021-12-13 at 17.56 1.png",
      "name": "",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.blackColor,
        body: Column(
          children: [
            recentlyPlayedUI(),
            SizedBox(height: 10),
            recentlyPlayedListUI(),
            SizedBox(height: 10),
            review2021(),
            SizedBox(height: 20),
            reviewListUI(),
            SizedBox(height: 10),
            editorPicksUi(),
          ],
        ),
      ),
    );
  }

  Widget recentlyPlayedUI() {
    return Padding(
      padding: const EdgeInsets.all(11.0),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                "Recently played",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 100),
              SvgPicture.asset(
                "assets/svg/HomeVector.svg",
                width: 22,
                height: 22,
              ),
              SizedBox(width: 21),
              SvgPicture.asset(
                "assets/svg/orientation lock.svg",
                width: 22,
                height: 22,
              ),
              SizedBox(width: 21),
              SvgPicture.asset(
                "assets/svg/Settings.svg",
                width: 22,
                height: 22,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget recentlyPlayedListUI() {
    return SizedBox(
      height: 130,

      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: mRecentlyPlayedList.length,
        itemBuilder: (_, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 11.0),
            child: Column(
              children: [
                Image.asset(
                  mRecentlyPlayedList[index]['imgPath'],
                  height: 100,
                  width: 100,
                ),
                SizedBox(height: 8),
                Text(
                  mRecentlyPlayedList[index]['name'],
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget review2021() {
    return Padding(
      padding: const EdgeInsets.only(left: 11.0),
      child: Row(
        children: [
          Image.asset("assets/1st row/2023.png", height: 58, width: 58),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "#SPOTIFYWRAPPED",
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
                Text(
                  "Your 2025 in review",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget reviewListUI() {
    return SizedBox(
      height: 200,

      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: mTopSongs.length,
        itemBuilder: (_, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 11.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  mTopSongs[index]['imgPath'],
                  height: 150,
                  width: 150,
                ),
                SizedBox(height: 8),

                Text(
                  mTopSongs[index]['name'],
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget editorPicksUi() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 11.0),
          child: Text(
            "Editor\'s picks",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ),
        SizedBox(height: 8),

        SizedBox(
          height: 200,

          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: mEdictorsPicksList.length,
            itemBuilder: (_, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 11.0),
                child: Column(
                  children: [
                    Image.asset(
                      mEdictorsPicksList[index]['imgPath'],
                      height: 150,
                      width: 150,
                    ),
                    SizedBox(height: 8),
                    Text(
                      mEdictorsPicksList[index]['name'],
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
