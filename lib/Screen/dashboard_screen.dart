import 'package:flutter/material.dart';
import 'package:login_goggle/View/wisata_view.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late YoutubePlayerController _youtubeController;
  int selectedFilterIndex = 0;
  final List<String> filterOptions = [
    'Wisata',
    'Kuliner',
    'Penginapan',
    'Transportasi',
  ];

  @override
  void initState() {
    super.initState();
    _youtubeController = YoutubePlayerController.fromVideoId(
      videoId:
          YoutubePlayerController.convertUrlToId(
            'https://youtu.be/qoR5jLxdphc',
          ) ??
          '',
      params: const YoutubePlayerParams(
        showFullscreenButton: true,
        showControls: true,
        // autoPlay: false,
      ),
    );
  }

  @override
  void dispose() {
    // _youtubeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade700,
        elevation: 0,
        title: Row(
          children: [
            Image.asset('assets/logo.png', height: 36),
            const SizedBox(width: 8),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: () {
              // Toggle language logic here
            },
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.blue.shade700,
              Colors.blue.shade800,
              Colors.blue.shade900,
            ],
          ),
        ),
        child: ListView(
          children: [
            const SizedBox(height: 5),
            // Banner
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  'assets/tumpak_sewu.jpg',
                  width: 350,
                  height: 161,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // === CARD 1: Search + Kategori ===
            Card(
              elevation: 5,
              color: Colors.white,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              margin: EdgeInsets.zero, // tanpa padding samping
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // SizedBox(height: 10),
                    // Input Search
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: Container(
                        height: 38, // Tinggi search bar diatur di sini
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Colors.blue),
                          color: Colors.white,
                        ),
                        child: Row(
                          children: [
                            const SizedBox(width: 12),
                            const Icon(
                              Icons.search,
                              color: Colors.blue,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                decoration: const InputDecoration(
                                  hintText: 'Hari ini mau kemana nih?',
                                  hintStyle: TextStyle(
                                    color: Colors.blue,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  border: InputBorder.none,
                                  isDense: true,
                                  contentPadding: EdgeInsets.zero,
                                ),
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.only(right: 4),
                              child: ElevatedButton(
                                onPressed: () {
                                  print("Cari ditekan");
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 5,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  minimumSize: const Size(70, 20),
                                  elevation: 0,
                                ),
                                child: const Text(
                                  'Cari',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'Kategori',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 25),
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            CategoryIcon(
                              imagePath: 'assets/wisata.png',
                              label: 'Wisata',
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const WisataView(),
                                  ), // Ganti dengan halaman yang sesuai
                                );
                              },
                            ),
                            CategoryIcon(
                              imagePath: 'assets/desa_wisata.png',
                              label: 'Desa Wisata',
                              onTap: () {
                                
                              },
                            ),
                            CategoryIcon(
                              imagePath: 'assets/penginapan.png',
                              label: 'Penginapan',
                              onTap: () {
                                
                              },
                            ),
                            CategoryIcon(
                              imagePath: 'assets/transportasi.png',
                              label: 'Transportasi',
                              onTap: () {
                                
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children:  [
                            CategoryIcon(
                              imagePath: 'assets/kuliner.png',
                              label: 'Kuliner',
                              onTap: () {
                                
                              },
                            ),
                            CategoryIcon(
                              imagePath: 'assets/berita.png',
                              label: 'Berita',
                              onTap: () {
                                
                              },
                            ),
                            CategoryIcon(
                              imagePath: 'assets/event.png',
                              label: 'Event',
                              onTap: () {
                                
                              },
                            ),
                            CategoryIcon(
                              imagePath: 'assets/katalog.png',
                              label: 'Katalog',
                              onTap: () {
                                
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),

            // === YOUTUBE PLAYER ===
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: YoutubePlayer(controller: _youtubeController),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // === CARD 2: Rekomendasi - Terdekat - Event ===
            Card(
              elevation: 5,
              color: Colors.white,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.only(topLeft: Radius.circular(0)),
              ),
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Rekomendasi',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 10),
                    //button
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(filterOptions.length, (index) {
                          final isSelected = selectedFilterIndex == index;

                          return Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: OutlinedButton(
                              onPressed: () {
                                setState(() {
                                  selectedFilterIndex = index;
                                });
                              },
                              style: OutlinedButton.styleFrom(
                                backgroundColor:
                                    isSelected ? Colors.blue : Colors.white,
                                side: BorderSide(color: Colors.blue),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 10,
                                ),
                              ),
                              child: Text(
                                filterOptions[index],
                                style: TextStyle(
                                  color:
                                      isSelected ? Colors.white : Colors.black,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                    const SizedBox(height: 25),

                    SizedBox(
                      height: 200,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.only(bottom: 10),
                        children: const [
                          PlaceCard(
                            image: 'assets/tumpak_sewu.jpg',
                            title: 'Tumpak Sewu',
                            location: 'Besukcitung, Sidamulya',
                          ),
                          PlaceCard(
                            image: 'assets/puncak_b_29.png',
                            title: 'Puncak B-29',
                            location: 'Kecamatan Senduro',
                          ),
                          PlaceCard(
                            image: 'assets/ranu_pane.jpg',
                            title: 'Ranu Poni',
                            location: 'Ranu Poni',
                          ),
                          PlaceCard(
                            image: 'assets/ranu_pane.jpg',
                            title: 'Ranu Poni',
                            location: 'Ranu Poni',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    const Text(
                      'Wisata Terdekat',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 200,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.only(bottom: 10),
                        children: const [
                          PlaceCard(
                            image: 'assets/alun_alun.png',
                            title: 'Alun-Alun Kota',
                            location: '46,4 Km',
                          ),
                          PlaceCard(
                            image: 'assets/kebun_teh.png',
                            title: 'Kebun Teh',
                            location: '42,1 Km',
                          ),
                          PlaceCard(
                            image: 'assets/hutan_pinus.png',
                            title: 'Hutan Pinus',
                            location: '35,4 Km',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    const Text(
                      'Event',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 200,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.only(bottom: 10),
                        children: const [
                          PlaceCard(
                            image: 'assets/candipuro.png',
                            title: 'Candipuro Festival',
                            location: 'Candi Agung',
                          ),
                          PlaceCard(
                            image: 'assets/wisata_desa.png',
                            title: 'Festival Wisata De',
                            location: 'Lapangan tumpak Selo',
                          ),
                          PlaceCard(
                            image: 'assets/jaran_kecak.png',
                            title: 'Jaran Kencak',
                            location: 'Pantai Lumajang',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryIcon extends StatelessWidget {
  final String imagePath;
  final String label;
  final VoidCallback onTap; // Menambahkan parameter onTap

  const CategoryIcon({
    Key? key,
    required this.imagePath,
    required this.label,
    required this.onTap, // Menerima parameter onTap
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Membungkus dengan GestureDetector agar onTap berfungsi
      onTap: onTap, // Menjalankan onTap ketika kategori diklik
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        color: Colors.white,
        margin: const EdgeInsets.all(1),
        child: Container(
          width: 62,
          height: 62,
          alignment: Alignment.center,
          child: Padding(
            padding: const EdgeInsets.all(1),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(imagePath, width: 30, height: 30),
                const SizedBox(height: 5),
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class PlaceCard extends StatelessWidget {
  final String image;
  final String title;
  final String location;

  const PlaceCard({
    super.key,
    required this.image,
    required this.title,
    required this.location,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(left: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      elevation: 5,
      child: Container(
        width: 150,
        height: 225,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: Image.asset(
                image,
                width: 150,
                height: 125,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
              child: Row(
                children: [
                  Icon(Icons.location_on, color: Colors.red, size: 14),
                  const SizedBox(width: 1),
                  Text(
                    location,
                    style: TextStyle(fontSize: 10, color: Colors.grey[800]),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
