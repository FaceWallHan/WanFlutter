import 'package:flutter/material.dart';

import 'bottom_bar_widget.dart';

class ContentPageView extends StatefulWidget {
  final PageController pageController;
  final Function(int) onPageChanged;

  const ContentPageView(
      {super.key, required this.pageController, required this.onPageChanged});

  @override
  State<ContentPageView> createState() => _ContentPageViewState();
}

class _ContentPageViewState extends State<ContentPageView> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: PageView(
      controller: widget.pageController,
      onPageChanged: widget.onPageChanged,
      children: BottomBarWidget.navigationMap.values
          .map((e) => Center(
                child: Text(e),
              ))
          .toList(),
    ));
  }
}
