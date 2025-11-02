import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:spotify_ui/domain/app_colors.dart';
import 'package:spotify_ui/ui/custom_widgets/my_library_liked_widget.dart';
import 'package:spotify_ui/ui/custom_widgets/type_chip_widget.dart';
import 'package:spotify_ui/ui/dashboard/library/my_profile.dart';

class LibraryBottomNavPage extends StatefulWidget {
  @override
  State<LibraryBottomNavPage> createState() => _LibraryBottomNavPageState();
}

class _LibraryBottomNavPageState extends State<LibraryBottomNavPage> {
  List<String> mTypes = ["Playlists", "Artists", "Albums", "Podcasts & Shows"];

  List<Map<String, dynamic>> mArtistList = [
    {
      "imgPath": "assets/imp/2nd.png",
      "name": "Lana Del Rey",
      "subname": "Artist",
    },
    {
      "imgPath": "assets/imp/Lana.png",
      "name": "Lolo Zouai",
      "subname": "Artist",
    },
    {
      "imgPath": "assets/imp/Frnt.png",
      "name": "Front Left",
      "subname": "Playlist | Spotify",
    },
    {
      "imgPath": "assets/imp/marley.png",
      "name": "Marvin Gaye",
      "subname": "Artist",
    },
    {
      "imgPath": "assets/imp/img.png",
      "name": "Les",
      "subname": "E  Song | Childish Gambino",
    },
  ];
  int valueUsed = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.blackColor,
        body: Column(
          children: [
            SizedBox(height: 14),
            titleUi(),
            SizedBox(height: 14),
            typeChipUI(),
            SizedBox(height: 21),
            recentlyPlayed(),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 16),
                    MyLibraryLikedWidget(
                      mTitle: "Liked Songs",
                      mSubTitle: "Playlist | 58 songs",
                      isLeadingGradient: true,
                      mGradientColors: [
                        Color(0xff4A39EA),
                        Color(0xff868AE1),
                        Color(0xffB9D4DB),
                      ],
                    ),
                    SizedBox(height: 5),
                    MyLibraryLikedWidget(
                      mTitle: "New Episodes",
                      mSubTitle: "Updates 2 days ago",
                      mSolidColor: Color(0XFF5E3B7A),
                      mLeadingIcon: Icons.notifications_active,
                      mLeadingIconColor: Colors.green,
                    ),
                    SizedBox(height: 14),
                    ListView.builder(
                      itemCount: mArtistList.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (_, index) {
                        return Column(
                          children: [
                            ListTile(
                              leading: Image.asset(
                                mArtistList[index]['imgPath'],
                                width: 60,
                                height: 60,
                              ),
                              title: Text(mArtistList[index]['name']),
                              subtitle: Text(mArtistList[index]['subname']),
                              titleTextStyle: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                              subtitleTextStyle: TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget titleUi() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            decoration: BoxDecoration(shape: BoxShape.circle),
            child: Center(
              child: InkWell(
                child: Image.asset(
                  "assets/png/ui_user.png",
                  width: 50,
                  height: 50,
                ),
                onTap: () {
                  setState(() {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MyProfileNavPage(
                          profilePicPath: "assets/png/ui_user.png",
                        ),
                      ),
                    );
                  });
                },
              ),
            ),
          ),
          SizedBox(width: 14),
          Text(
            "Your Library",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Spacer(),
          Icon(Icons.add, size: 35, color: Colors.grey),
        ],
      ),
    );
  }

  Widget typeChipUI() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 11.0),
      child: SizedBox(
        height: 40,
        child: ListView.builder(
          itemCount: mTypes.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (_, index) {
            return TypeChipWidget(typeName: mTypes[index]);
          },
        ),
      ),
    );
  }

  Widget recentlyPlayed() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 11.0),
      child: Row(
        children: [
          RotatedBox(
            quarterTurns: 3,
            child: Icon(
              Icons.compare_arrows_rounded,
              color: Colors.white,
              size: 16,
            ),
          ),
          Text(
            "Recently played",
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          Spacer(),
          SvgPicture.asset("assets/svg/Component 17.svg"),
        ],
      ),
    );
  }
}
