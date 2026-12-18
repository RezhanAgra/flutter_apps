import 'package:flutter_apps/apps/pages/home_pages.dart';
import 'package:flutter_apps/apps/pages/profile_page.dart';
import 'package:flutter_apps/apps/pages/saved_page.dart';
import 'package:material_ui/material_ui.dart';

class MenuNavbar extends StatefulWidget {
  const MenuNavbar({super.key});

  @override
  State<MenuNavbar> createState() => _MenuNavbarState();
}

class _MenuNavbarState extends State<MenuNavbar> {
  int _selectedIndex = 0;

  static const _pages = [HomePages(), SavedPages(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack menjaga posisi scroll dan isian form saat pindah tab.
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Jelajah',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_outline),
            selectedIcon: Icon(Icons.favorite),
            label: 'Tersimpan',
          ),
          NavigationDestination(
            icon: Icon(Icons.account_circle_outlined),
            selectedIcon: Icon(Icons.account_circle),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
