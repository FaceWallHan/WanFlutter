import 'package:flutter/material.dart';

class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Flex(
        direction: Axis.horizontal,
        children: [
          Expanded(
              child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xfff3f4f6),
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: const Flex(
              direction: Axis.horizontal,
              children: [
                Icon(
                  Icons.search,
                  color: Color(0xff8c8d92),
                ),
                SizedBox(
                  width: 8,
                ),
                Text(
                  "搜索稀土掘金",
                  style: TextStyle(
                      fontSize: 14,
                      color: Color(0xff8c8f92),
                      decoration: TextDecoration.none,
                      fontWeight: FontWeight.normal),
                )
              ],
            ),
          )),
          const SizedBox(
            width: 8,
          ),
          const Icon(Icons.assistant_photo)
        ],
      ),
    );
  }
}
