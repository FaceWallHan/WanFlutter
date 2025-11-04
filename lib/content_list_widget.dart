import 'package:flutter/material.dart';

class ContentListWidget extends StatelessWidget {
  const ContentListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Flex(
              direction: Axis.vertical,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const Flex(
                  direction: Axis.horizontal,
                  children: [
                    Text(
                      "一起学flutter",
                      style: TextStyle(
                          fontSize: 14,
                          color: Colors.black,
                          decoration: TextDecoration.none),
                    ),
                  ],
                ),
                const Flex(
                  direction: Axis.horizontal,
                  children: [
                    Icon(Icons.person),
                    SizedBox(
                      width: 4,
                    ),
                    Text("coder_pig")
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                const Flex(
                  direction: Axis.horizontal,
                  children: [
                    Expanded(
                        child: Text(
                          "时代峰峻了思考的放开了教师节快乐地方就是看漏点击福克斯搭建开发手机打开发送点击开发技术的开发律师代理费是劳动法",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ))
                  ],
                ),
                const SizedBox(
                  height: 8,
                ),
                Flex(
                  direction: Axis.horizontal,
                  children: [
                    const Icon(Icons.lightbulb_outline),
                    const Text("999+"),
                    const SizedBox(
                      width: 18,
                    ),
                    const Icon(Icons.keyboard_voice),
                    const Text("999+"),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(5)),
                      child: const Text(
                        "flutter",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    const Icon(Icons.more_vert)
                  ],
                ),
              ],
            ),
          );
        },
        separatorBuilder: (BuildContext context, int index) {
          return const Divider(
            color: Color(0xfff3f4f6),
            thickness: 8,
          );
        },
        itemCount: 50);
  }
}
