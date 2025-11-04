import 'package:flutter/material.dart';
import 'package:wan_flutter/content_list_widget.dart';

class ContentWidget extends StatefulWidget {
  const ContentWidget({super.key});

  @override
  State<ContentWidget> createState() => _ContentWidgetState();
}

class _ContentWidgetState extends State<ContentWidget>
    with SingleTickerProviderStateMixin {
  final _tabStrList = <String>[
    '关注',
    '推荐',
    '热榜',
    '头条',
    '后端',
    '前端',
    'Android',
    'iOS',
    '人工智能',
    '开发工具'
  ];

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabStrList.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pageChild = TabBarView(
        controller: _tabController,
        children: _tabStrList
            .map((e) => Text(
                  e,
                  style: const TextStyle(backgroundColor: Colors.blue),
                ))
            .toList());
    return Expanded(
        child: Scaffold(
      body: Flex(
        direction: Axis.vertical,
        children: [
          TabBar(
            tabAlignment: TabAlignment.center,
            tabs: _tabStrList
                .map((e) => Tab(
                      text: e,
                    ))
                .toList(),
            isScrollable: true,
            controller: _tabController,
          ),
          const Expanded(child: ContentListWidget())
        ],
      ),
    ));
  }
}
