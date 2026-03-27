import 'package:flutter/material.dart';
import 'about.dart';


class HomeFile extends StatefulWidget {
  const HomeFile({super.key});

  @override
  State<HomeFile> createState() => _HomeFileState();
}

class _HomeFileState extends State<HomeFile> {
  String searchQuery = "";
  bool showOnlyFavorites = false;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Map<String, dynamic>> allImages = [
    {"path": "assets/images/pic2.jpg", "date": "2/19/2026", "tag": "flowers", "isFavorite": false},
    {"path": "assets/images/pic1.jpg", "date": "3/3/2026", "tag": "bears", "isFavorite": false},
    {"path": "assets/images/pic3.jpg", "date": "3/5/2026", "tag": "plants", "isFavorite": false},
    {"path": "assets/images/sunset1.jpg", "date": "3/10/2026", "tag": "sunset", "isFavorite": false},
    {"path": "assets/images/sunset2.jpg", "date": "3/15/2026", "tag": "sunset", "isFavorite": false},
    {"path": "assets/images/sunset3.jpg", "date": "3/20/2026", "tag": "sunset", "isFavorite": false},
  ];

  void _showProfile(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        padding: const EdgeInsets.all(30),
        child: SingleChildScrollView( 
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage('assets/images/icon.jpg'),
              ),
              const SizedBox(height: 15),
              const Text(
                "Aliyah M. Maglonso",
                style: TextStyle(fontFamily: 'CenturyGothic', fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const Text(
                "BSIT Student | aliyahmaglonso5@gmail.com",
                textAlign: TextAlign.center,
                style: TextStyle(fontFamily: 'CenturyGothic', color: Colors.grey),
              ),
              const Divider(height: 30),
              
              const Text("SCAN TO SHARE GALLERY", 
                style: TextStyle(fontFamily: 'CenturyGothic', fontSize: 10, letterSpacing: 2, color: Colors.blueGrey)),
              const SizedBox(height: 15),
              
              // --- QR SECTION WITH COMING SOON BADGE
              Stack(
                alignment: Alignment.topRight,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.blueGrey.withOpacity(0.2)),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Icon(Icons.qr_code_2, size: 100, color: Colors.blueGrey), 
                  ),
                  // The "Coming Soon" Badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD1D9E0),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      "COMING SOON",
                      style: TextStyle(
                        fontFamily: 'CenturyGothic',
                        fontSize: 8,
                        fontWeight: FontWeight.bold,
                        color: Colors.blueGrey,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.redAccent),
                title: const Text("Logout", style: TextStyle(fontFamily: 'CenturyGothic', color: Colors.redAccent)),
                onTap: () => Navigator.pop(context),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredImages = allImages.where((image) {
      final tag = image['tag']!.toLowerCase();
      final date = image['date']!.toLowerCase();
      final query = searchQuery.toLowerCase();
      final matchesSearch = tag.contains(query) || date.contains(query);

      if (showOnlyFavorites) {
        return matchesSearch && (image['isFavorite'] == true);
      }
      return matchesSearch;
    }).toList();

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xFFF0F8FF),
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFFD1D9E0)),
              child: Center(
                child: Image.asset('assets/images/lumina.png', height: 60, fit: BoxFit.contain),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home_outlined),
              title: const Text("Home", style: TextStyle(fontFamily: 'CenturyGothic')),
              onTap: () {
                setState(() => showOnlyFavorites = false);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.favorite_border, color: Colors.redAccent),
              title: const Text("Favorites", style: TextStyle(fontFamily: 'CenturyGothic')),
              onTap: () {
                setState(() => showOnlyFavorites = true);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text("About App", style: TextStyle(fontFamily: 'CenturyGothic')),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const AboutFile()));
              },
            ),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.blueGrey),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Container(
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFD1D9E0).withOpacity(0.5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: TextField(
              onChanged: (value) => setState(() => searchQuery = value),
              style: const TextStyle(fontFamily: 'CenturyGothic'),
              decoration: InputDecoration(
                hintText: showOnlyFavorites ? 'Search favorites...' : 'Search image...',
                hintStyle: const TextStyle(fontFamily: 'CenturyGothic'),
                prefixIcon: const Icon(Icons.search, size: 20),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 8),
              ),
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: GestureDetector(
              onTap: () => _showProfile(context),
              child: const CircleAvatar(
                radius: 18,
                backgroundImage: AssetImage('assets/images/icon.jpg'),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          if (showOnlyFavorites)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Chip(
                label: const Text("Viewing Favorites", style: TextStyle(fontFamily: 'CenturyGothic')),
                onDeleted: () => setState(() => showOnlyFavorites = false),
              ),
            ),
          Expanded(
            child: filteredImages.isEmpty
                ? Center(
                    child: Text(
                      showOnlyFavorites ? "No favorites yet!" : "No memories for '$searchQuery'",
                      style: const TextStyle(fontFamily: 'CenturyGothic', color: Colors.blueGrey),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    itemCount: filteredImages.length,
                    itemBuilder: (context, index) {
                      final item = filteredImages[index];
                      final originalIndex = allImages.indexOf(item);
                      return _buildGalleryCard(context, originalIndex, item['path']!, item['date']!, item['isFavorite']);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  void _showImageDetail(BuildContext context, String imagePath, String date) {
  showDialog(
    context: context,
    builder: (context) => Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white, 
          borderRadius: BorderRadius.circular(30)
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 1. DELETE THE ROW & ICONBUTTON. REPLACED WITH ALIGN:
            Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.cancel, color: Color(0xFFD1D9E0), size: 40),
              ),
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(imagePath, fit: BoxFit.contain),
            ),
            const SizedBox(height: 15),
            Text(
              date, 
              style: const TextStyle(
                fontFamily: 'CasualCursive', 
                fontSize: 24, 
                color: Colors.grey
              )
            ),
          ],
        ),
      ),
    ),
  );
}

  Widget _buildGalleryCard(BuildContext context, int originalIndex, String imagePath, String date, bool isFavorite) {
    return GestureDetector(
      onTap: () => _showImageDetail(context, imagePath, date),
      child: Container(
        margin: const EdgeInsets.only(bottom: 25),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
        ),
        child: Column(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                  child: Image.asset(imagePath, height: 220, width: double.infinity, fit: BoxFit.cover),
                ),
                Positioned(
                  bottom: 10,
                  left: 10,
                  child: GestureDetector(
                    onTap: () => setState(() => allImages[originalIndex]['isFavorite'] = !isFavorite),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(color: Colors.white70, shape: BoxShape.circle),
                      child: Icon(isFavorite ? Icons.favorite : Icons.favorite_border, color: Colors.redAccent, size: 20),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [Text(date, style: const TextStyle(fontFamily: 'CasualCursive', fontSize: 16))],
              ),
            ),
          ],
        ),
      ),
    );
  }
}