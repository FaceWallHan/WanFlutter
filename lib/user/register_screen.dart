import 'package:flutter/material.dart';
import 'package:wan_flutter/my_colors.dart';
import 'package:wan_flutter/toast_utils.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _passwordAgainController = TextEditingController();

  void _login() {
    final username = _usernameController.text;
    final password = _passwordController.text;

    if (username.isEmpty || password.isEmpty) {
      ToastUtil.show(msg: "用户名或密码不能为空");
      return;
    }
    ToastUtil.show(msg: "当前登录的用户名_____${username}________$password");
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
            TextField(
              obscureText: true,
              controller: _passwordAgainController,
              decoration: const InputDecoration(
                  labelText: "确认密码", border: OutlineInputBorder()),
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
              onTap: () {},
            )
          ],
        ),
      ),
    );
  }
}
