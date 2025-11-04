import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wan_flutter/base_response.dart';
import 'package:wan_flutter/dio_client.dart';
import 'package:wan_flutter/login_status.dart';
import 'package:wan_flutter/main.dart';
import 'package:wan_flutter/my_colors.dart';
import 'package:wan_flutter/shared_preference_util.dart';
import 'package:wan_flutter/toast_utils.dart';
import 'package:wan_flutter/user/register_screen.dart';
import 'package:wan_flutter/user_info.dart';

import '../exception/other.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _usernameController.text = "1428528183@qq.com";
    _passwordController.text = "t635fhcp";
  }

  void _login() {
    final username = _usernameController.text;
    final password = _passwordController.text;

    if (username.isEmpty || password.isEmpty) {
      ToastUtil.show(msg: "用户名或密码不能为空");
      return;
    }
    showLoadingDialog(context, canPop: false);
    final map = <String, String>{"username": username, "password": password};
    DioClient().post("user/login", params: map).then((value) {
      Navigator.pop(context);
      final response = DataResponse<UserInfo>.fromJson(
          value.data, (json) => UserInfo.fromJson(json));
      ToastUtil.show(msg: "登录成功");
      Provider.of<LoginStatus>(context, listen: false).updateLogin(true);
      final cookies = value.headers['Set-Cookie'];
      if (cookies != null) {
        DioClient().setCookies(cookies);
        SharedPreferenceUtils.getInstance()
            .then((value) => value.putStringList('cookies', cookies));
        Navigator.pop(context);
      }
    }).catchError((e) {
      Navigator.pop(context);
      if (e is OtherException) {
        ToastUtil.show(msg: "登录失败：${e.msg}");
      } else {
        ToastUtil.show(msg: "登录失败：$e");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: MyColors.leiMuBlue,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          "登录页",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Flex(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          direction: Axis.vertical,
          children: [
            TextField(
              controller: _usernameController,
              decoration: const InputDecoration(
                  labelText: "用户名", border: OutlineInputBorder()),
            ),
            const SizedBox(
              height: 20,
            ),
            TextField(
              obscureText: true,
              controller: _passwordController,
              decoration: const InputDecoration(
                  labelText: "密码", border: OutlineInputBorder()),
            ),
            const SizedBox(
              height: 20,
            ),
            MaterialButton(
              onPressed: () => _login(),
              color: MyColors.leiMuBlue,
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: const Text(
                "登录",
                style: TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            GestureDetector(
              child: Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.all(12),
                child: const Text(
                  "去注册",
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return const RegisterScreen();
                }));
              },
            )
          ],
        ),
      ),
    );
  }
}
