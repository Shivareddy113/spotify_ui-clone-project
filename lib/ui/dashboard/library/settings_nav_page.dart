import 'package:flutter/material.dart';
import 'package:spotify_ui/domain/app_colors.dart';

class SettingsNavPage extends StatelessWidget {
  List<String> mLists = [
    "Account",
    "Data Saver",
    "Languages",
    "Playback",
    "Explicit Content",
    "Devices",
    "Car",
    "Social",
    "Voice Assistant & Apps",
    "Storage",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      body: Column(
        children: [
          SizedBox(height: 35),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                InkWell(
                  child: Icon(
                    Icons.arrow_back_ios_new_sharp,
                    color: Colors.grey,
                  ),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),

                Text(
                  "Settings",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                InkWell(
                  child: Icon(
                    Icons.arrow_back_ios_new_sharp,
                    color: AppColors.blackColor,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 14),
          ListTile(
            leading: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage("assets/png/ui_user.png"),
                ),
              ),
            ),
            title: Text(
              "maya",
              style: TextStyle(
                color: Colors.white60,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(
              "View profile",
              style: TextStyle(color: Colors.grey),
            ),
            trailing: Icon(
              Icons.chevron_right_sharp,
              color: Colors.grey,
              size: 30,
            ),
          ),
          Expanded(
            child: ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              itemCount: mLists.length,
              itemBuilder: (_, index) {
                return ListTile(
                  title: Text(
                    mLists[index],
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  trailing: Icon(
                    Icons.chevron_right_sharp,
                    color: Colors.grey,
                    size: 30,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
