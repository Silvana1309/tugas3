import 'package:flutter/material.dart';

void main() {
  runApp(const RootApp());
}

class RootApp extends StatefulWidget {
  const RootApp({super.key});

  @override
  State<RootApp> createState() => _RootAppState();
}

class _RootAppState extends State<RootApp> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    LayoutDemoPage(),
    ProdiListPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gabungan Flutter Scroll',
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            _selectedIndex == 0 ? "Danau Toba" : "List Prodi UNTAR",
          ),
          backgroundColor:
          _selectedIndex == 0 ? Colors.blue : Colors.purple,
        ),
        body: _pages[_selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          items: const [
            BottomNavigationBarItem(
                icon: Icon(Icons.image), label: "Layout"),
            BottomNavigationBarItem(
                icon: Icon(Icons.list), label: "Prodi"),
          ],
        ),
      ),
    );
  }
}

/// ================= PAGE 1: Layout Demo (scrollable) =================
class LayoutDemoPage extends StatelessWidget {
  const LayoutDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView( // langsung pakai ListView agar scroll lancar
      children: const [
        ImageSection(image: 'assets/images/danautoba.jpeg'),
        TitleSection(
          name: 'Lake Toba',
          location: 'Samosir, North Sumatra',
        ),
        ButtonSection(),
        TextSection(
          description:
          'Lake Toba (Indonesian: Danau Toba, Toba Batak:;) is a large '
              'natural lake in North Sumatra, Indonesia, occupying the caldera of '
              'the Toba supervolcano. The lake is located in the middle of '
              'the northern part of the island of Sumatra, with a surface elevation '
              'of about 900 metres (2,953 ft), the lake stretches '
              'from 2.88°N 98.52°E to 2.35°N 99.1°E. '
              'The lake is about 100 kilometres (62 miles) long, 30 kilometres (19 mi) wide, '
              'and up to 505 metres (1,657 ft) deep. It is the largest lake in Indonesia '
              'and the largest volcanic lake in the world. '
              'Toba Caldera is one of twenty geoparks in Indonesia, '
              'and was recognised in July 2020 as one of the UNESCO Global Geoparks.',
        ),
      ],
    );
  }
}

class TitleSection extends StatelessWidget {
  const TitleSection({super.key, required this.name, required this.location});

  final String name;
  final String location;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(location, style: TextStyle(color: Colors.grey[500])),
              ],
            ),
          ),
          const FavoriteWidget(),
        ],
      ),
    );
  }
}

class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    final Color color = Theme.of(context).primaryColor;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ButtonWithText(color: color, icon: Icons.call, label: 'CALL'),
          ButtonWithText(color: color, icon: Icons.near_me, label: 'ROUTE'),
          ButtonWithText(color: color, icon: Icons.share, label: 'SHARE'),
        ],
      ),
    );
  }
}

class ButtonWithText extends StatelessWidget {
  const ButtonWithText({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
  });

  final Color color;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color),
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}

class TextSection extends StatelessWidget {
  const TextSection({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Text(description, softWrap: true),
    );
  }
}

class ImageSection extends StatelessWidget {
  const ImageSection({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return Image.asset(image, width: 600, height: 240, fit: BoxFit.cover);
  }
}

class FavoriteWidget extends StatefulWidget {
  const FavoriteWidget({super.key});

  @override
  State<FavoriteWidget> createState() => _FavoriteWidgetState();
}

class _FavoriteWidgetState extends State<FavoriteWidget> {
  bool _isFavorited = true;
  int _favoriteCount = 41;

  void _toggleFavorite() {
    setState(() {
      if (_isFavorited) {
        _favoriteCount -= 1;
        _isFavorited = false;
      } else {
        _favoriteCount += 1;
        _isFavorited = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          padding: const EdgeInsets.all(0),
          alignment: Alignment.center,
          icon: (_isFavorited
              ? const Icon(Icons.star)
              : const Icon(Icons.star_border)),
          color: Colors.red[500],
          onPressed: _toggleFavorite,
        ),
        SizedBox(width: 18, child: Text('$_favoriteCount')),
      ],
    );
  }
}

/// ================= PAGE 2: List Prodi UNTAR (sudah bisa scroll) =================
class ProdiListPage extends StatelessWidget {
  const ProdiListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(10),
      children: const [
        ListTile(
            title: Text('115 - Manajemen Bisnis',
                style: TextStyle(fontSize: 20, color: Colors.yellow))),
        ListTile(
            title: Text('125 - Akuntansi Bisnis',
                style: TextStyle(fontSize: 20, color: Colors.yellow))),
        ListTile(
            title: Text('205 - Ilmu Hukum',
                style: TextStyle(fontSize: 20, color: Colors.red))),
        ListTile(
            title: Text('315 - Arsitektur',
                style: TextStyle(fontSize: 20, color: Colors.blue))),
        ListTile(
            title: Text('325 - Teknik Sipil',
                style: TextStyle(fontSize: 20, color: Colors.blue))),
        ListTile(
            title: Text('345 - Teknik Perencanaan Wilayah dan Kota',
                style: TextStyle(fontSize: 20, color: Colors.blue))),
        ListTile(
            title: Text('405 - Kedokteran',
                style: TextStyle(fontSize: 20, color: Colors.green))),
        ListTile(
            title: Text('515 - Teknik Mesin',
                style: TextStyle(fontSize: 20, color: Colors.blue))),
        ListTile(
            title: Text('525 - Teknik Elektro',
                style: TextStyle(fontSize: 20, color: Colors.blue))),
        ListTile(
            title: Text('535 - Teknik Informatika',
                style: TextStyle(fontSize: 20, color: Colors.purple))),
        ListTile(
            title: Text('545 - Teknik Industri',
                style: TextStyle(fontSize: 20, color: Colors.blue))),
        ListTile(
            title: Text('615 - Desain Interior',
                style: TextStyle(fontSize: 20, color: Colors.brown))),
        ListTile(
            title: Text('625 - Desain Komunikasi Visual',
                style: TextStyle(fontSize: 20, color: Colors.brown))),
        ListTile(
            title: Text('705 - Psikologi',
                style: TextStyle(fontSize: 20, color: Colors.cyan))),
        ListTile(
            title: Text('825 - Sistem Informasi',
                style: TextStyle(fontSize: 20, color: Colors.purple))),
        ListTile(
            title: Text('835 - Sistem Komputer',
                style: TextStyle(fontSize: 20, color: Colors.purple))),
        ListTile(
            title: Text('915 - Ilmu Komunikasi',
                style: TextStyle(fontSize: 20, color: Colors.orange))),
      ],
    );
  }
}