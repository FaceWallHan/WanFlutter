import 'package:flutter/material.dart';

class BottomBarWidget extends StatefulWidget {
  const BottomBarWidget({super.key});

  @override
  State<BottomBarWidget> createState() => _BottomBarWidgetState();
}

class _BottomBarWidgetState extends State<BottomBarWidget> {
  int _position = 0;

  final _navigationMap = <IconData, String>{
    Icons.home: "首页",
    Icons.whatshot: "沸点",
    Icons.zoom_out: "发现",
    Icons.book: "课程",
    Icons.settings: "我",
  };

  @override
  Widget build(BuildContext context) {
    final items = _navigationMap.entries
        .map((e) => BottomNavigationBarItem(icon: Icon(e.key), label: e.value))
        .toList();
    return BottomNavigationBar(
      items: items,
      type: BottomNavigationBarType.fixed,
      onTap: (position) => setState(() => _position = position),
      selectedItemColor: Colors.blue,
      unselectedItemColor: Colors.black,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      currentIndex: _position,
    );
  }
}
