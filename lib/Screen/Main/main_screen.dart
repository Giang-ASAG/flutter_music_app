import 'package:flutter/material.dart';
import 'package:musicapp/Screen/Home/home_screen.dart';
import 'package:musicapp/Screen/Search/search_screen.dart';
import 'package:musicapp/Screen/Playing/playing_screen.dart';
import 'package:musicapp/Widgets/bottom_nav.dart';
import 'package:musicapp/Widgets/mini_player.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedTab = 0;
  Key _miniPlayerKey = UniqueKey();

  // THÊM LẠI BIẾN _pages
  final List<Widget> _pages = [
    const HomeScreen(),
    const SearchScreen(),
    const Center(child: Text('Library Screen', style: TextStyle(color: Colors.white))),
    const Center(child: Text('Profile Screen', style: TextStyle(color: Colors.white))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedTab,
        children: _pages,
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          MiniPlayer(
            key: _miniPlayerKey,
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PlayingScreen()),
              );
              // Tạo key mới để force rebuild MiniPlayer
              setState(() {
                _miniPlayerKey = UniqueKey();
              });
            },
          ),
          CustomBottomNav(
            currentIndex: _selectedTab,
            onTap: (index) {
              setState(() {
                _selectedTab = index;
              });
            },
          ),
        ],
      ),
    );
  }
}