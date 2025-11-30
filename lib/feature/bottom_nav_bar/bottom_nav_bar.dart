import 'package:creativa_coffe/core/utils/app_colors.dart';
import 'package:creativa_coffe/feature/home/ui_screen/home_screen.dart';
import 'package:creativa_coffe/feature/order/ui_screens/order_screen.dart';
import 'package:flutter/material.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    OrderScreen(),
    Center(child: Text('Favorites')),
    Center(child: Text('Profile')),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: _widgetOptions[_selectedIndex],

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.85),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(22),
            topRight: Radius.circular(22),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed, // ثابت مايتحركش
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconSize: 26,

          selectedItemColor: Colors.brown,
          unselectedItemColor: Colors.grey.shade500,

          selectedFontSize: 13,
          unselectedFontSize: 12,

          currentIndex: _selectedIndex,
          onTap: _onItemTapped,

          items: [
            _navItem(Icons.home, "Home", 0),
            _navItem(Icons.shopping_cart, "Order", 1),
            _navItem(Icons.favorite, "Favorites", 2),
            _navItem(Icons.person, "Profile", 3),
          ],
        ),
      ),
    );
  }

  BottomNavigationBarItem _navItem(IconData icon, String label, int index) {
    final bool isSelected = index == _selectedIndex;

    return BottomNavigationBarItem(
      label: label,
      icon: Icon(
        icon,
        color: isSelected ? AppColors.primaryColor : AppColors.gray,
        size: isSelected ? 30 : 24, // تكبير الأيقونة وقت التحديد
      ),
    );
  }
}
