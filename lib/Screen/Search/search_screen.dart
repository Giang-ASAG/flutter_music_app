import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  int _selectedTab = 1; // Search tab selected

  final List<GenreItem> _topGenres = [
    GenreItem(
      title: 'Pop',
      color: const Color(0xFFE84545),
      image:
          'https://images.unsplash.com/photo-1514320291840-2e0a9bf2a9ae?w=400',
    ),
    GenreItem(
      title: 'Jazz',
      color: const Color(0xFFE87C1E),
      image:
          'https://images.unsplash.com/photo-1415201364774-f6f0bb35f28f?w=400',
    ),
    GenreItem(
      title: 'Hard Rock',
      color: const Color(0xFF1E88E5),
      image:
          'https://images.unsplash.com/photo-1498038432885-c6f3f1b912ee?w=400',
    ),
    GenreItem(
      title: 'Hip Hop',
      color: const Color(0xFF43A047),
      image:
          'https://images.unsplash.com/photo-1571330735066-03aaa9429d89?w=400',
    ),
    GenreItem(
      title: 'Classic',
      color: const Color(0xFF8E24AA),
      image:
          'https://images.unsplash.com/photo-1507838153414-b4b713384a76?w=400',
    ),
    GenreItem(
      title: 'Rock',
      color: const Color(0xFF1565C0),
      image:
          'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=400',
    ),
  ];

  final List<BrowseItem> _browseItems = [
    BrowseItem(
      title: 'Podcasts',
      image:
          'https://images.unsplash.com/photo-1590602847861-f357a9332bbc?w=400',
    ),
    BrowseItem(
      title: 'Radio',
      image:
          'https://images.unsplash.com/photo-1524678606370-a47ad25cb82a?w=400',
    ),
    BrowseItem(
      title: 'Mood',
      image:
          'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?w=400',
    ),
    BrowseItem(
      title: 'In car',
      image:
          'https://images.unsplash.com/photo-1449965408869-eaa3f722e40d?w=400',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),

                // Search bar with filter
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: TextField(
                          controller: _searchController,
                          style: const TextStyle(color: Colors.black),
                          decoration: InputDecoration(
                            hintText: 'Search music',
                            hintStyle: TextStyle(color: Colors.grey.shade600),
                            prefixIcon: Icon(
                              Icons.search,
                              color: Colors.grey.shade600,
                            ),
                            suffixIcon: Icon(
                              Icons.mic,
                              color: Colors.grey.shade600,
                            ),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 15,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade900,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.tune),
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // Your top genres
                const Text(
                  'Your top genres',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 15),

                // Genres grid
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                    childAspectRatio: 1.8,
                  ),
                  itemCount: _topGenres.length,
                  itemBuilder: (context, index) {
                    final genre = _topGenres[index];
                    return _buildGenreCard(genre);
                  },
                ),

                const SizedBox(height: 30),

                // Browse all
                const Text(
                  'Browse all',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 15),

                // Browse grid
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                    childAspectRatio: 1.2,
                  ),
                  itemCount: _browseItems.length,
                  itemBuilder: (context, index) {
                    final item = _browseItems[index];
                    return _buildBrowseCard(item);
                  },
                ),

                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGenreCard(GenreItem genre) {
    return GestureDetector(
      onTap: () {
        print('Genre tapped: ${genre.title}');
      },
      child: Container(
        decoration: BoxDecoration(
          color: genre.color,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: genre.color.withOpacity(0.3),
              blurRadius: 8,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              left: 15,
              top: 15,
              child: Text(
                genre.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Positioned(
              right: -10,
              bottom: -10,
              child: Transform.rotate(
                angle: 0.3,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      image: NetworkImage(genre.image),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBrowseCard(BrowseItem item) {
    return GestureDetector(
      onTap: () {
        print('Browse tapped: ${item.title}');
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade900,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(15),
              child: Text(
                item.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: Align(
                alignment: Alignment.bottomRight,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(8),
                      bottomRight: Radius.circular(12),
                    ),
                    image: DecorationImage(
                      image: NetworkImage(item.image),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class GenreItem {
  final String title;
  final Color color;
  final String image;

  GenreItem({required this.title, required this.color, required this.image});
}

class BrowseItem {
  final String title;
  final String image;

  BrowseItem({required this.title, required this.image});
}
