import 'package:flutter/material.dart';
import 'package:spotify_ui/domain/app_colors.dart';
import 'package:spotify_ui/ui/custom_widgets/album_row_widget.dart';

class SearchBottomNavPage extends StatelessWidget {
  List<Map<String, dynamic>> mTopgenres = [
    {"imgPath": "assets/png/Album.png", "name": "Pop"},
    {"imgPath": "assets/png/Icon.png", "name": "Indie"},
  ];
  List<Map<String, dynamic>> mTopPodcastList = [
    {"imgPath": "assets/png/Icon.png", "name": ""},
    {"imgPath": "assets/png/Icon.png", "name": ""},
  ];

  List<Map<String, dynamic>> mBrowseallList = [
    {"imgPath": "assets/png/Icon.png", "name": "2025 Wrapped"},
    {"imgPath": "assets/png/Icon.png", "name": "podcasts"},
  ];

  List<Map<String, dynamic>> mBrowseall = [
    {"imgPath": "assets/png/Icon.png", "name": "Made for you"},
    {"imgPath": "assets/png/Icon.png", "name": "Charts"},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.blackColor,
        body: Column(
          children: [
            SizedBox(height: 14),
            titleUI(),
            SizedBox(height: 14),
            searchBarUI(),
            SizedBox(height: 25),
            topGenres(),
            SizedBox(height: 25),
            popularPodcastUI(),
            SizedBox(height: 25),
            browseAll(),
            SizedBox(height: 15),
            browse(),
          ],
        ),
      ),
    );
  }

  Widget titleUI() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 11.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Search",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Spacer(),
          Icon(Icons.camera_alt_outlined, size: 30, color: Colors.white),
        ],
      ),
    );
  }

  Widget searchBarUI() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 11.0),

      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(11),
        ),

        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: TextField(
            autofocus: false,

            cursorColor: AppColors.primaryColor,
            decoration: InputDecoration(
              hintText: "Artists, songs, or podcasts",
              hintStyle: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
              prefixIcon: Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: Icon(Icons.search, color: Colors.black),
              ),
              prefixIconConstraints: BoxConstraints(minHeight: 0, minWidth: 0),
              border: InputBorder.none,
              focusedBorder: InputBorder.none,
              enabledBorder: InputBorder.none,
            ),
          ),
        ),
      ),
    );
  }

  Widget topGenres() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 11.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your Top Genres',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),

          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: mTopgenres.length,
              itemBuilder: (_, index) {
                return AlbumRowWidget(
                  thumbnailPath: mTopgenres[index]['imgPath'],
                  albumName: mTopgenres[index]['name'],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget popularPodcastUI() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 11.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Popular podcast categories',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),

          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: mTopPodcastList.length,
              itemBuilder: (_, index) {
                return AlbumRowWidget(
                  thumbnailPath: mTopPodcastList[index]['imgPath'],
                  albumName: mTopPodcastList[index]['name'],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget browseAll() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 11.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Browse all',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),

          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: mBrowseallList.length,
              itemBuilder: (_, index) {
                return AlbumRowWidget(
                  thumbnailPath: mBrowseallList[index]['imgPath'],
                  albumName: mBrowseallList[index]['name'],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget browse() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 11.0),
      child: SizedBox(
        height: 120,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: mBrowseall.length,
          itemBuilder: (_, index) {
            return AlbumRowWidget(
              thumbnailPath: mBrowseall[index]['imgPath'],
              albumName: mBrowseall[index]['name'],
            );
          },
        ),
      ),
    );
  }
}
