import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wan_flutter/bottom_bar_widget.dart';
import 'package:wan_flutter/content_page_view.dart';
import 'package:wan_flutter/drawer_screen.dart';
import 'package:wan_flutter/login_status.dart';
import 'package:wan_flutter/my_colors.dart';
import 'package:wan_flutter/shared_preference_util.dart';

import 'dio_client.dart';

void showLoadingDialog(BuildContext context, {bool canPop = true}) {
  showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return WillPopScope(
            child: const Center(
              child: SizedBox(
                width: 100,
                height: 100,
                child: Card(
                  color: Colors.white,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(
                        valueColor:
                            AlwaysStoppedAnimation<Color>(MyColors.leiMuBlue),
                      )
                    ],
                  ),
                ),
              ),
            ),
            onWillPop: () async => canPop);
      });
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  DioClient.init("https://www.wanandroid.com/");
  SharedPreferenceUtils.getInstance().then((value) {
    final cookies = value.getStringList('cookies');
    DioClient().setCookies(cookies);
  });
  runApp(ChangeNotifierProvider(
    create: (context) => LoginStatus(),
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _currentIndex = 0;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _pageChanged(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _onItemTapped(int selectedIndex) {
    _pageController.jumpToPage(selectedIndex);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: MyColors.leiMuBlue,
        title: Text(
          widget.title,
          style: const TextStyle(color: Colors.white),
        ),
      ),
      drawer: const DrawerScreen(),
      body: Container(
        color: Colors.white,
        child: Flex(
          direction: Axis.vertical,
          children: [
            ContentPageView(
                pageController: _pageController, onPageChanged: _pageChanged),
            BottomBarWidget(
              currentIndex: _currentIndex,
              onItemSelected: _onItemTapped,
            )
          ],
        ),
      ),
    );
  }
}
