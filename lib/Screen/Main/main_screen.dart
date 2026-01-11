import 'package:flutter/material.dart';
import 'package:musicapp/Screen/Home/home_screen.dart';
import 'package:musicapp/Screen/Search/search_screen.dart';
import 'package:musicapp/Widgets/bottom_nav.dart';
import 'package:permission_handler/permission_handler.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedTab = 0;

  // Danh sách 4 màn hình chính
  final List<Widget> _pages = [
    const HomeScreen(),
    const SearchScreen(),
    const Center(child: Text('Library Screen')),
    const Center(child: Text('Profile Screen')),
  ];

  @override
  void initState() {
    super.initState();
    // Dùng addPostFrameCallback để đảm bảo Activity đã sẵn sàng
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _init();
    });
  }

  Future<void> _init() async {
    // Delay thêm để chắc chắn Activity đã ready
    await Future.delayed(const Duration(milliseconds: 800));

    if (mounted) {
      await requestPermissions();
    }
  }

  Future<void> requestPermissions() async {
    try {
      // Request từng permission riêng để tránh lỗi
      await Permission.notification.request();

      // Chỉ request storage/photos/audio cho music app
      if (Theme.of(context).platform == TargetPlatform.android) {
        // Android 13+ dùng audio, photos, videos
        await Permission.audio.request();
        await Permission.videos.request();
      } else {
        // iOS dùng photos
        await Permission.photos.request();
      }
    } catch (e) {
      print('Permission request error: $e');
      // Không crash app nếu permission fail
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _selectedTab, children: _pages),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: _selectedTab,
        onTap: (index) {
          setState(() {
            _selectedTab = index;
          });
        },
      ),
    );
  }
}
