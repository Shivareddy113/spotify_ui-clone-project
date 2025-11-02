import 'package:flutter/cupertino.dart';
import 'package:spotify_ui/ui/choose_artist/choose_artist_page.dart';
import 'package:spotify_ui/ui/choose_artist/choose_podcast_page.dart';
import 'package:spotify_ui/ui/create_account/create_account_page.dart';
import 'package:spotify_ui/ui/dashboard/dashboard_page.dart';
import 'package:spotify_ui/ui/dashboard/library/my_profile.dart';
import 'package:spotify_ui/ui/intro/intro_page.dart';
import 'package:spotify_ui/ui/splash/splash_page.dart';

class AppRoutes {
  static const String splash_page = '/splash';
  static const String intro_page = '/intro';
  static const String create_account_page = '/create_account';
  static const String choose_artist_page = '/choose_artist';
  static const String choose_podcast_page = '/choose_podcast';
  static const String dashboard_page = '/dashboard_page';



  static Map<String, Widget Function(BuildContext)> getRoutes() => {
    splash_page: (context) => SplashPage(),
    intro_page: (context) => IntroPage(),
    create_account_page: (context) => CreateAccountPage(),
    choose_artist_page: (context) => ChooseArtistPage(),
    choose_podcast_page: (context) => ChoosePodcastPage(),
    dashboard_page: (context) => DashBoardPage(),

  };
}
