import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wan_flutter/Integral.dart';
import 'package:wan_flutter/base_response.dart';
import 'package:wan_flutter/dio_client.dart';
import 'package:wan_flutter/exception/other.dart';
import 'package:wan_flutter/exception/un_login.dart';
import 'package:wan_flutter/login_status.dart';
import 'package:wan_flutter/toast_utils.dart';
import 'package:wan_flutter/user/login_screen.dart';

class DrawerScreen extends StatefulWidget {
  const DrawerScreen({super.key});

  @override
  State<DrawerScreen> createState() => _DrawerScreenState();
}

class _DrawerScreenState extends State<DrawerScreen> {
  Integral? _interval;

  @override
  void initState() {
    super.initState();
    Provider.of<LoginStatus>(context, listen: false)
        .addListener(() => _requestCoin());
    _requestCoin();
  }

  void _requestCoin() {
    DioClient().get("lg/coin/userinfo/json").then((value) {
      setState(() {
        _interval = DataResponse<Integral>.fromJson(
            value.data, (json) => Integral.fromJson(json)).data;
      });
    }).catchError((e) {
      if (e is UnLoginException) {
        ToastUtil.show(msg: "未登录，请先登录");
      } else if (e is OtherException) {
        ToastUtil.show(msg: e.msg);
      } else {
        ToastUtil.show(msg: "请求失败：${e.toString()}");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          DrawerHeader(
              decoration: const BoxDecoration(color: Color(0xff5a78ea)),
              child: GestureDetector(
                child: Text(
                  _interval != null ? _interval!.username! : "Van ♂ Android",
                  style: const TextStyle(color: Colors.white, fontSize: 24),
                ),
                onTap: () {
                  if (_interval != null) {
                    return;
                  }
                  Navigator.push(context, MaterialPageRoute(builder: (context) {
                    return const LoginScreen();
                  }));
                },
              )),
          const ListTile(
            leading: Icon(Icons.settings),
            title: Text("系统设置"),
          ),
          ListTile(
            leading: const Icon(Icons.score),
            title:
                Text("我的积分${_interval != null ? _interval!.coinCount! : ""}"),
          ),
          const ListTile(
            leading: Icon(Icons.logout),
            title: Text("退出登录"),
          )
        ],
      ),
    );
  }
}
