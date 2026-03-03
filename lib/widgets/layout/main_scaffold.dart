import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainScaffold extends StatefulWidget {
  final Widget child;
  
  const MainScaffold({super.key, required this.child});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _currentIndex = 0;
  
  final List<BottomNavigationBarItem> _items = const [
    BottomNavigationBarItem(
      icon: Icon(Icons.monitor_heart),
      label: '监护',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.desktop_windows),
      label: '大屏',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.person),
      label: '我的',
    ),
  ];
  
  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
    
    switch (index) {
      case 0:
        context.go('/preHospital');
        break;
      case 1:
        context.go('/green');
        break;
      case 2:
        context.go('/me');
        break;
    }
  }
  
  @override
  Widget build(BuildContext context) {
    // 根据当前路由更新选中索引
    final String location = GoRouterState.of(context).uri.toString();
    if (location.startsWith('/green')) {
      _currentIndex = 1;
    }else if (location.startsWith('/preHospital')) {
      _currentIndex = 0;
    }else if (location.startsWith('/me')) {
      _currentIndex = 2;
    }
    
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: BottomNavigationBar(
        items: _items,
        currentIndex: _currentIndex,
        onTap: _onItemTapped,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Theme.of(context).cardColor,
        elevation: 8,
      ),
    );
  }
}
