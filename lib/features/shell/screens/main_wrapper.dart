import 'package:flutter/material.dart';

import 'package:app_dart/core/theme/app_theme.dart';
import 'package:app_dart/features/job/screens/applications_screen.dart';
import 'package:app_dart/features/chat/screens/chat_list_screen.dart';
import './dashboard_screen.dart';
import 'package:app_dart/features/settings/screens/settings_screen.dart';

class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _currentIndex = 0;
  int _applicationsRefreshToken = 0;

  late final List<Widget> _pages = <Widget>[
    const DashboardScreen(showBottomNavigationBar: false),
    ApplicationsScreen(
      key: ValueKey<int>(_applicationsRefreshToken),
      showBackButton: false,
    ),
    const ChatListScreen(),
    const SettingsScreen(showBackButton: false),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.veryLightGray,
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => _selectTab(index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Trang chủ',
          ),
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            selectedIcon: Icon(Icons.assignment),
            label: 'Đơn ứng tuyển',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline),
            selectedIcon: Icon(Icons.chat_bubble),
            label: 'Tin nhắn',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Cá nhân',
          ),
        ],
      ),
    );
  }

  void _selectTab(int index) {
    setState(() {
      _currentIndex = index;
      if (index == 1) {
        _applicationsRefreshToken++;
        _pages[1] = ApplicationsScreen(
          key: ValueKey<int>(_applicationsRefreshToken),
          showBackButton: false,
        );
      }
    });
  }
}


