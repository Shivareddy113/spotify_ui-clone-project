import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:palette_generator/palette_generator.dart';
import 'package:spotify_ui/domain/app_colors.dart' show AppColors;
import 'package:spotify_ui/domain/ui_helper.dart';
import 'package:spotify_ui/ui/custom_widgets/my_compact_music_player_widget.dart';
import 'package:spotify_ui/ui/dashboard/library/my_profile.dart';
import 'package:spotify_ui/ui/dashboard/library/settings_nav_page.dart';
import 'navigations/home_bottom_nav_page.dart';
import 'library/library_bottom_nav_page.dart';
import 'navigations/search_bottom_nav_page.dart';

class DashBoardPage extends StatefulWidget {
  const DashBoardPage({super.key});

  @override
  State<DashBoardPage> createState() => _DashBoardPageState();
}

class _DashBoardPageState extends State<DashBoardPage> {
  PaletteGenerator? paletteGenerator;
  double currentValue = 34;
  bool isPlaying = false;

  @override
  void initState() {
    super.initState();
    initializePaletteGenerator();
  }

  initializePaletteGenerator() async {
    paletteGenerator = await getColorPalette("assets/1st row/1st.png");
  }

  int selectedBottomIndex = 0;

  List<Widget> mBottomNavPages = [
    HomeBottomNavPage(),
    SearchBottomNavPage(),
    LibraryBottomNavPage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          mBottomNavPages[selectedBottomIndex],
          Align(
            alignment: Alignment.bottomCenter,

            child: InkWell(
              onTap: () {
                showModalBottomSheet(
                  isScrollControlled: true,
                  context: context,
                  builder: (context) {
                    return Container(
                      width: double.infinity,
                      height: double.infinity,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            HSLColor.fromColor(
                              paletteGenerator!.dominantColor!.color,
                            ).withLightness(0.38).toColor(),

                            Colors.black,
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          stops: [0.16, 1.0],
                        ),
                      ),
                      child: Stack(
                        children: [
                          Column(
                            children: [
                              SizedBox(height: 34),
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,

                                  children: [
                                    InkWell(
                                      child: SvgPicture.asset(
                                        "assets/svg/Chevron left.svg",
                                      ),
                                      onTap: () {
                                        Navigator.pop(context);
                                      },
                                    ),
                                    Text(
                                      "1(Remastered)",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SvgPicture.asset("assets/svg/more.svg"),
                                  ],
                                ),
                              ),
                              SizedBox(height: 21),
                              Padding(
                                padding: const EdgeInsets.all(20.0),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(11),
                                  child: Image.asset(
                                    "assets/imp/important.png",
                                  ),
                                ),
                              ),
                              Column(
                                children: [
                                  ListTile(
                                    title: Text(
                                      "From Me to You - Mono / Remastered",
                                      maxLines: 1,
                                      softWrap: false,
                                    ),
                                    subtitle: Text("The Beatles"),
                                    titleTextStyle: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 22,
                                      overflow: TextOverflow.fade,
                                    ),
                                    subtitleTextStyle: TextStyle(
                                      color: Colors.grey,
                                    ),
                                    trailing: Icon(
                                      Icons.favorite_border,
                                      size: 26,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  StatefulBuilder(
                                    builder: (_, ss) {
                                      return Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 16,
                                        ),
                                        child: SliderTheme(
                                          data: SliderThemeData(
                                            overlayShape:
                                                SliderComponentShape.noOverlay,
                                          ),
                                          child: Slider(
                                            activeColor: Colors.white,
                                            thumbColor: Colors.white,
                                            inactiveColor: Colors.grey,
                                            min: 0,
                                            max: 100,
                                            autofocus: true,
                                            value: currentValue,
                                            onChanged: (value) {
                                              currentValue = value;
                                              ss(() {});
                                            },
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16.0,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,

                                      children: [
                                        Text(
                                          "0:38",
                                          style: TextStyle(
                                            color: Colors.grey,
                                            fontSize: 12,
                                          ),
                                        ),
                                        Text(
                                          "-1:18",
                                          style: TextStyle(
                                            color: Colors.grey,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,

                                      children: [
                                        SvgPicture.asset(
                                          "assets/svg/ic_shuffle.svg",
                                        ),
                                        Icon(
                                          Icons.skip_previous_sharp,
                                          color: Colors.white,
                                          size: 40,
                                        ),
                                        StatefulBuilder(
                                          builder: (context, ss) {
                                            return InkWell(
                                              onTap: () {
                                                isPlaying = !isPlaying;
                                                ss(() {});
                                              },
                                              child: Icon(
                                                isPlaying
                                                    ? Icons
                                                          .pause_circle_filled_sharp
                                                    : Icons
                                                          .play_circle_fill_sharp,
                                                color: Colors.white,
                                                size: 70,
                                              ),
                                            );
                                          },
                                        ),
                                        Icon(
                                          Icons.skip_next_sharp,
                                          color: Colors.white,
                                          size: 40,
                                        ),
                                        SvgPicture.asset(
                                          "assets/svg/ic_repeat.svg",
                                          color: AppColors.primaryColor,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.all(16.0),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        SizedBox(width: 5),
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.bluetooth,
                                              color: Color(0XFF17B54E),
                                              size: 14,
                                            ),
                                            SizedBox(width: 1),

                                            Text(
                                              "BEATSPILL+",
                                              style: TextStyle(
                                                color: Color(0XFF17B54E),
                                                fontSize: 12,
                                                fontWeight: FontWeight.normal,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Spacer(),

                                        SvgPicture.asset(
                                          "assets/svg/ic_share.svg",
                                          width: 25,
                                          height: 25,
                                        ),
                                        SizedBox(width: 25),

                                        Icon(
                                          Icons.playlist_play_sharp,
                                          color: Colors.white,
                                          size: 30,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: Container(
                              margin: EdgeInsets.symmetric(horizontal: 16),
                              height: 70,
                              width: double.infinity,

                              decoration: BoxDecoration(
                                color: Color(0XFFD8672A),
                                borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(7),
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(11.0),
                                child: Row(
                                  children: [
                                    Text(
                                      "Lyrics",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        vertical: 11,
                                      ),
                                      width: 88,

                                      child: Row(
                                        children: [
                                          Text(
                                            'MORE',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12,
                                            ),
                                          ),
                                          SvgPicture.asset(
                                            "assets/svg/ic_arrow.svg",
                                          ),
                                        ],
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.black54,
                                        borderRadius: BorderRadius.circular(
                                          100,
                                        ),
                                      ),
                                    ),
                                  ],
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
              child: MyCompactMusicPlayerWidget(
                albumTitle: "The B",
                songTitle: "From Me to You - Mono / Remastered",
                bgColor: Color(0XFF702F3D),
                thumbnailPath: "assets/1st row/1st.png",
                isBluetooth: true,
                bluetoothName: "BEATSPILL+",
              ),
            ),
          ),
        ],
      ),

      backgroundColor: AppColors.blackColor,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedBottomIndex,
        selectedLabelStyle: TextStyle(color: AppColors.blackColor),
        unselectedLabelStyle: TextStyle(color: AppColors.greyColor),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.whiteColor,
        unselectedItemColor: AppColors.greyColor,
        backgroundColor: AppColors.secondaryBlackColor,
        onTap: (value) {
          selectedBottomIndex = value;
          setState(() {});
        },
        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/png/Vector (3).png",
              width: 20,
              height: 20,
              color: Colors.grey,
            ),
            label: "Home",
            activeIcon: Image.asset(
              "assets/png/Vector.png",
              width: 20,
              height: 20,
              color: Colors.white,
            ),
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/png/Vector (1).png",
              width: 20,
              height: 20,
              color: Colors.grey,
            ),
            label: "Search",
            activeIcon: Image.asset(
              "assets/png/Vector (1).png",
              width: 20,
              height: 20,
              color: Colors.white,
            ),
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              "assets/png/Vector (2).png",
              width: 20,
              height: 20,
              color: Colors.grey,
            ),
            label: "Library",
            activeIcon: Image.asset(
              "assets/png/Vector (2).png",
              width: 20,
              height: 20,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
