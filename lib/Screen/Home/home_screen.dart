import 'package:flutter/material.dart';
import 'package:musicapp/Screen/Playing/playing_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedTab = 0;
  int _selectedCategory = 1; // Album is selected by default

  final List<String> _categories = [
    'All',
    'Album',
    'Playlist',
    'Artist',
    'Explore',
  ];

  final List<AlbumItem> _albums = [
    AlbumItem(
      title: 'Islamic - Mix',
      image:
      'https://images.unsplash.com/photo-1583324113626-70df0f4deaab?w=400',
      color: Colors.orange,
    ),
    AlbumItem(
      title: 'Durod - Sharif',
      image:
      'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400',
      color: Colors.grey.shade800,
    ),
    AlbumItem(
      title: 'Quranic - Sura',
      image:
      'https://images.unsplash.com/photo-1609599006353-e629aaabfeae?w=400',
      color: Colors.brown.shade300,
    ),
    AlbumItem(
      title: 'All Zikirs',
      image:
      'https://images.unsplash.com/photo-1564769625905-50e93615e769?w=400',
      color: Colors.cyan.shade300,
    ),
    AlbumItem(
      title: 'Prayer Times',
      image:
      'https://images.unsplash.com/photo-1591604466107-ec97de577aff?w=400',
      color: Colors.grey.shade700,
    ),
    AlbumItem(
      title: 'Nasheed',
      image:
      'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=400',
      color: Colors.orange,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery
        .of(context)
        .size;

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Music',
                    style: TextStyle(
                      fontSize: size.width * 0.08,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.notifications_outlined),
                        color: Colors.white,
                      ),
                      IconButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(
                            builder: (context) => const PlayingScreen(),));
                        },
                        icon: const Icon(Icons.settings_outlined),
                        color: Colors.white,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Category tabs
            SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  final isSelected = _selectedCategory == index;
                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: ChoiceChip(
                      label: Text(_categories[index]),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          _selectedCategory = index;
                        });
                      },
                      backgroundColor: Colors.grey.shade800,
                      selectedColor: const Color(0xFFFF1744),
                      labelStyle: TextStyle(
                        color: Colors.white,
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // Section title
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Explore The Album',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 15),

            // Album grid
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 0.85,
                ),
                itemCount: _albums.length,
                itemBuilder: (context, index) {
                  final album = _albums[index];
                  return _buildAlbumCard(album);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAlbumCard(AlbumItem album) {
    return GestureDetector(
      onTap: () {
        print('Album tapped: ${album.title}');
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: album.color,
                image: DecorationImage(
                  image: NetworkImage(album.image),
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 8,
                    spreadRadius: 2,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            album.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class AlbumItem {
  final String title;
  final String image;
  final Color color;

  AlbumItem({required this.title, required this.image, required this.color});
}
