import 'package:flutter/material.dart';

import 'aoc_page.dart';
import 'ar_page.dart';
import 'si_page.dart';
import 'std_details.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  static const List<String> _titles = [
    'Dashboard',
    'Dashboard',
    'Dashboard',
    'Dashboard',
  ];

  static const List<String> _pageTitles = [
    'Area of Circle',
    'Simple Interest',
    'Arithmetic',
    'Student Details',
  ];

  static const List<Color> _appBarColors = [
    Color(0xFF6EC6F7),
    Color(0xFF81C784),
    Color(0xFFFFB74D),
    Color(0xFFB39DDB),
  ];

  static const List<Color> _tabColors = [
    Color(0xFF1976D2),
    Color(0xFF2E7D32),
    Color(0xFFE65100),
    Color(0xFF6A1B9A),
  ];

  static const List<Widget> _pages = [
    AocPage(),
    SiPage(),
    ArPage(),
    StdDetailsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        title: Text(
          _titles[_selectedIndex],
          style: const TextStyle(
            color: Color(0xFF263238),
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        backgroundColor: _appBarColors[_selectedIndex],
        foregroundColor: const Color(0xFF263238),
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
            child: Text(
              _pageTitles[_selectedIndex],
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF4A4A4A),
                fontSize: 24,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Container(
              color: const Color(0xFFF7F9FC),
              child: SafeArea(top: false, child: _pages[_selectedIndex]),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Color(0xFFBFEA9B),
          border: Border(top: BorderSide(color: Color(0xFFE4E4E4))),
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color(0xFFBFEA9B),
          elevation: 0,
          currentIndex: _selectedIndex,
          selectedItemColor: _tabColors[_selectedIndex],
          unselectedItemColor: Colors.black87,
          selectedFontSize: 13,
          unselectedFontSize: 13,
          onTap: (index) => setState(() => _selectedIndex = index),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.circle, size: 27),
              label: 'AOC',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.percent, size: 27),
              label: 'SIP',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calculate, size: 27),
              label: 'AP',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline, size: 27),
              label: 'Students',
            ),
          ],
        ),
      ),
    );
  }
}
