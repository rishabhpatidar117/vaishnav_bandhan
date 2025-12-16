import 'package:provider/provider.dart';
import 'package:vaishnav_bandhan/core/utils/colors.dart';
import 'package:vaishnav_bandhan/features/base/favorite/favourite.dart';
import 'package:vaishnav_bandhan/features/base/home/home.dart';
import 'package:vaishnav_bandhan/features/base/interest/interest.dart';
import 'package:vaishnav_bandhan/features/base/profile/screens/profile.dart';
import 'package:vaishnav_bandhan/features/base/search/search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/provider/app_level_provider.dart';
import 'search/serach_controller.dart';

class BaseScreen extends StatefulWidget {
  static const String routeName = "/home";
  static const String homeRouteName = "/home";
  final String? id;

  const BaseScreen({super.key, this.id});

  @override
  State<BaseScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<BaseScreen> {
  final YSearchController _ySearchController = YSearchController.instace;
  // final InterestCountController _interestCountController =
  //     InterestCountController.instance;
  int _currentIndex = 0;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AppLevelProvider>(
        context,
        listen: false,
      ).initAppNotifications();
    });
    super.initState();
  }

  List<Widget> widgetList = [
    const HomePage(),
    const FavouritePage(),
    const SearchPage(),
    const InterestsPage(),
    const ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (_currentIndex == 0) {
          SystemChannels.platform.invokeMethod("SystemNavigator.pop");
        } else {
          setState(() {
            _currentIndex = 0;
          });
        }
        if (_currentIndex == 2) {
          _ySearchController.clearFields();
        }
      },
      child: Scaffold(
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        body: widgetList[_currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          unselectedItemColor: Colors.white70,
          fixedColor: Colors.white,
          backgroundColor: AppColors.bgColor,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          currentIndex: _currentIndex,
          type: BottomNavigationBarType.fixed,
          items: [
            const BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              label: 'Home',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border),
              label: 'Favorites',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: 'Search',
            ),
            BottomNavigationBarItem(
              icon: _buildInterestIcon,
              // hasNotification
              //     ? Badge(child: Icon(Icons.notifications))
              //     : Icon(Icons.notifications),
              label: 'Interests',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  Widget get _buildInterestIcon =>
      //  Obx(() {
      // print(_interestCountController.pendingCount.value);
      // final totalPending = _interestCountController.pendingCount.value;
      // const totalPending = 0;
      //  totalPending == 0 ?
      const Icon(Icons.notifications_none_outlined);
  // : Badge(
  //     backgroundColor: Colors.amber.shade900,
  //     label: Text("$totalPending"),
  //     child: const Icon(Icons.notifications_none_outlined));
  // });
}
