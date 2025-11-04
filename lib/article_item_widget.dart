import 'package:flutter/material.dart';

class ArticleItemWidget extends StatefulWidget {
  const ArticleItemWidget({super.key});

  @override
  State<ArticleItemWidget> createState() => _ArticleItemWidgetState();
}

class _ArticleItemWidgetState extends State<ArticleItemWidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return Container(
              color: Colors.white,
              alignment: Alignment.center,
              child: const Text('文章阅读页'));
        }));
      },
      child: const Flex(
        direction: Axis.vertical,
        children: [],
      ),
    );
  }
}
