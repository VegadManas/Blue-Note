import 'package:bluenote/screens/auth/forgot_password.dart';
import 'package:bluenote/screens/auth/login_screen.dart';
import 'package:bluenote/screens/auth/new_passward.dart';
import 'package:bluenote/screens/auth/otp_screen.dart';
import 'package:bluenote/screens/auth/register_screen.dart';
import 'package:bluenote/screens/chat_screen/chat_screen.dart';
import 'package:bluenote/screens/home_screen/home_screen.dart';
import 'package:bluenote/screens/main_screen/main_screen.dart';
import 'package:bluenote/screens/message_screen.dart/create_group_screen.dart';
import 'package:bluenote/screens/notification_screen/notification_screen.dart';
import 'package:bluenote/screens/other_user_profile/other_user_profile_screen.dart';
import 'package:bluenote/screens/profile_screen_me/all_boards_screen.dart';
import 'package:bluenote/screens/profile_screen_me/all_collection_screen.dart';
import 'package:bluenote/screens/profile_screen_me/create_collection_screen.dart';
import 'package:bluenote/screens/profile_screen_me/create_new_board_screen.dart';
import 'package:bluenote/screens/profile_screen_me/edit_profile_screen.dart';
import 'package:bluenote/screens/profile_screen_me/profile_screen.dart';
import 'package:bluenote/screens/profile_screen_me/share_profie_screen.dart';
import 'package:bluenote/screens/profile_screen_me/change_background_screen.dart';
import 'package:bluenote/screens/reels_post_screen/reels_post_screen.dart';
import 'package:bluenote/screens/setting/screen/story_settings_screen.dart';
import 'package:bluenote/screens/story_screen.dart/story_screen.dart';
import 'package:get/get.dart';

import '../screens/auth/splash_screen.dart';

import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.login, page: () => const LoginScreen()),
    GetPage(name: AppRoutes.register, page: () => const RegisterScreen()),
    GetPage(
      name: AppRoutes.forgotPassword,
      page: () => const ForgotPasswordScreen(),
    ),
    GetPage(name: AppRoutes.otpscreen, page: () => const OtpScreen()),
    GetPage(name: AppRoutes.newpassword, page: () => const NewPasswordScreen()),
    GetPage(name: AppRoutes.homeScreen, page: () => const HomeScreen()),
    GetPage(name: AppRoutes.main, page: () => const MainScreen()),
    GetPage(
      name: AppRoutes.notification,
      page: () => const NotificationScreen(),
    ),
    GetPage(name: AppRoutes.creategrp, page: () => const CreateGroupScreen()),
    GetPage(name: AppRoutes.editprofile, page: () => const EditProfileScreen()),
    GetPage(
      name: AppRoutes.shareprofile,
      page: () => const ShareProfileScreen(),
    ),
    GetPage(
      name: AppRoutes.chagneback,
      page: () => const ChangeBackgroundScreen(),
    ),

    GetPage(name: AppRoutes.allboard, page: () => const AllBoardsScreen()),
    GetPage(name: AppRoutes.createboard, page: () => const CreateBoardScreen()),

    GetPage(
      name: AppRoutes.allcollection,
      page: () => const AllCollectionsScreen(),
    ),
    GetPage(
      name: AppRoutes.createcollection,
      page: () => const CreateCollectionScreen(),
    ),

    GetPage(
      name: AppRoutes.otherProfileScreen,
      page: () => const OtherUserProfileScreen(),
    ),
    GetPage(name: AppRoutes.story, page: () => const StoryScreen()),
    GetPage(
      name: AppRoutes.storysetting,
      page: () => const StorySettingsScreen(),
    ),
    GetPage(name: AppRoutes.reelspost, page: () => ReelsPostScreen()),
    GetPage(name: AppRoutes.mineprofile, page: () => ProfileScreen()),
    GetPage(name: AppRoutes.chatscreen, page: () => ChatScreen()),
  ];
}
