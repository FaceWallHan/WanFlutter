import 'package:flutter/material.dart';

class BottomBarWidget extends StatefulWidget {
  const BottomBarWidget(
      {super.key, required this.currentIndex, required this.onItemSelected});

  final int currentIndex;
  final Function(int) onItemSelected;
  static final navigationMap = <IconData, String>{
    Icons.home: "首页",
    Icons.article: "公众号",
    Icons.heart_broken: "其他"
  };

  @override
  State<BottomBarWidget> createState() => _BottomBarWidgetState();
}

class _BottomBarWidgetState extends State<BottomBarWidget> {


  @override
  Widget build(BuildContext context) {
    final items = BottomBarWidget.navigationMap.entries
        .map((e) => BottomNavigationBarItem(icon: Icon(e.key), label: e.value))
        .toList();
    return BottomNavigationBar(
      items: items,
      type: BottomNavigationBarType.fixed,
      onTap: widget.onItemSelected,
      selectedItemColor: Colors.blue,
      unselectedItemColor: Colors.black,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      currentIndex: widget.currentIndex,
    );
  }
}
