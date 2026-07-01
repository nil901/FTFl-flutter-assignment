import 'package:flutter/material.dart';
import 'package:ftfl_task/src/ui/screens/messages_screen.dart';
import 'home_screen.dart';
import 'activity_screen.dart';
import 'chat_screen.dart';
import 'profile_screen.dart';

class AppScreen extends StatefulWidget {
  const AppScreen({super.key});

  @override
  State<AppScreen> createState() => _AppScreenState();
}

class _AppScreenState extends State<AppScreen> {
  int _selectedIndex = 0;

  static const Color _selectedColor = Color(0xffC85A73);
  static const Color _unselectedColor = Colors.black54;

  final _screens = const [
    HomeScreen(),
    ActivityScreen(),
    Text('Admirers screen'),
    // ChatScreen(),
    MessagesScreen(),
    ProfileScreen(),
  ];

  final List<_NavItemData> _navItems = const [
    _NavItemData(icon: "assets/Icons/home.png", label: "Home"),
    _NavItemData(icon: "assets/Icons/play.png", label: "Date Now"),
    _NavItemData(icon: "assets/Icons/heart.png", label: "Admirers"),
    _NavItemData(icon: "assets/Icons/comment.png", label: "Chat"),
    _NavItemData(icon: "assets/Icons/date.png", label: "Events"),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          // increased overall bar height for a "proper" comfortable tap area
          height: 74,
          child: Row(
            children: List.generate(_navItems.length, (index) {
              final item = _navItems[index];
              final selected = _selectedIndex == index;
              return Expanded(
                child: InkWell(
                  onTap: () => _onItemTapped(index),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Single asset per icon, tinted pink when selected —
                      // no need for separate "active" icon images anymore.
                      Image.asset(
                        item.icon,
                        width: 24,
                        height: 24,
                        color: selected ? _selectedColor : _unselectedColor,
                        colorBlendMode: BlendMode.srcIn,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item.label,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight:
                              selected ? FontWeight.w600 : FontWeight.w400,
                          color: selected ? _selectedColor : _unselectedColor,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavItemData {
  final String icon;
  final String label;
  const _NavItemData({required this.icon, required this.label});
}
