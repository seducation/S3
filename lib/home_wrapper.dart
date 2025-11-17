import 'package:flutter/material.dart';
import 'package:myapp/chats_screen.dart';
import 'package:myapp/community_screen.dart';
import 'package:myapp/home_screen.dart';
import 'package:myapp/lens_screen.dart';
import 'package:myapp/search_screen.dart';

class HomeWrapper extends StatefulWidget {
  const HomeWrapper({super.key});

  @override
  State<HomeWrapper> createState() => _HomeWrapperState();
}

class _HomeWrapperState extends State<HomeWrapper> {
  int _bottomNavIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const ChatsScreen(),
    const SearchScreen(),
    const CommunityScreen(),
    const LensScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final selectedColor = theme.textTheme.bodyLarge?.color ?? theme.colorScheme.onSurface;
    final unselectedColor = theme.unselectedWidgetColor;

    return Scaffold(
      body: IndexedStack(
        index: _bottomNavIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _bottomNavIndex,
        onTap: (index) {
          setState(() {
            _bottomNavIndex = index;
          });
        },
        unselectedItemColor: unselectedColor,
        selectedItemColor: selectedColor,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            label: 'Chat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.group),
            label: 'Community',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.lens_outlined),
            label: 'Lens',
          ),
        ],
      ),
    );
  }
}
