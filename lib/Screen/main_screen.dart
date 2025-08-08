import 'package:flutter/material.dart';
import 'package:login_goggle/Screen/berita_screen.dart';
import 'package:login_goggle/Screen/dashboard_screen.dart';
import 'package:login_goggle/Screen/event_screen.dart';
import 'package:login_goggle/Screen/peta_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedButtomIndex = 0;

  final pages = [
    DashboardScreen(),
    BeritaScreen(),
    PetaScreen(),
    EventScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: pages[selectedButtomIndex],  // Mengganti body dengan halaman yang sesuai
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedButtomIndex,
        onTap: (index) {
          setState(() {
            selectedButtomIndex = index;
          });
        },
        selectedItemColor: Colors.blue,  // Menetapkan warna untuk ikon yang dipilih
        unselectedItemColor: Colors.black,  // Menetapkan warna untuk ikon yang tidak dipilih
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.library_books_outlined),
            label: 'Berita',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.map_outlined),
            label: 'Peta',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star),
            label: 'Event',
          ),
        ],
      ),
    );
  }
}

class ButtomMenuItem {
  final IconData icon;
  final IconData selectedIcon;
  final String label;

  ButtomMenuItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
  });
}

Widget buttomNavigationBar({
  required int selectedIndex,
  required List<ButtomMenuItem> items,
  required Function(int) onTap,
}) {
  return Container(
    width: double.infinity,
    height: 80,  // Menyesuaikan tinggi navbar
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(15),
        topRight: Radius.circular(15),
      ),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(items.length, (index) {
        final item = items[index];
        final isSelected = index == selectedIndex;

        return GestureDetector(
          onTap: () => onTap(index),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? Colors.blue : Colors.transparent, // Lingkaran berwarna biru saat dipilih
                ),
                child: Icon(
                  isSelected ? item.selectedIcon : item.icon,
                  color: isSelected ? Colors.white : Colors.black, // Ubah warna icon
                  size: 24, // Ukuran icon
                ),
              ),
              SizedBox(height: 4),
              Text(
                item.label,
                style: TextStyle(
                  color: isSelected ? Colors.blue : Colors.black, // Warna teks sesuai status selected
                  fontSize: 12,
                ),
              ),
            ],
          ),
        );
      }),
    ),
  );
}



