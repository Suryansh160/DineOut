import 'package:dineout/screens/friends.dart';
import 'package:dineout/screens/profilePage.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'restaurants.dart';
import 'homePage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomeContent(),
    const friendsPage(),
    // const FriendsPage(),
    const Center(child: Text('Discover Page', style: TextStyle(fontSize: 18))),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GNav(
          gap: 8,
          activeColor: Colors.white,
          iconSize: 24,
          textStyle: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w400,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
          duration: const Duration(milliseconds: 400),
          tabBackgroundColor: const Color.fromARGB(
            255,
            218,
            0,
            73,
          ).withOpacity(0.3),
          color: Colors.black,
          tabs: const [
            // GButton(icon: Icons.home, text: 'Home'),
            GButton(icon: Icons.restaurant, text: 'Restaurants'),
            GButton(icon: Icons.people, text: 'Friends'),
            GButton(icon: Icons.favorite_outline, text: 'Discover'),
            GButton(icon: Icons.person, text: 'Profile'),
          ],
          selectedIndex: _selectedIndex,
          onTabChange: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
        ),
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: RestaurantsPage());
  }
}
