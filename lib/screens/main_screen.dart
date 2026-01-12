import 'package:elancer_ui_app2/models/bn_screen.dart';
import 'package:elancer_ui_app2/screens/bn_screens/article_screen.dart';
import 'package:elancer_ui_app2/screens/bn_screens/favorite_screen.dart';
import 'package:elancer_ui_app2/screens/bn_screens/home_screen.dart';
import 'package:elancer_ui_app2/screens/bn_screens/settings_screen.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final List<BnScreen> _bnScreens = <BnScreen>[
    const BnScreen(title: 'Home', widget: HomeScreen()),
    const BnScreen(title: 'Favorites', widget: FavoriteScreen()),
    const BnScreen(title: 'Articles', widget: ArticleScreen()),
    const BnScreen(title: 'Settings', widget: SettingsScreen()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          _bnScreens[_currentIndex].title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 24,
          ),
        ),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(10),
                  bottomRight: Radius.circular(10),
                ),
                gradient: LinearGradient(
                  begin: AlignmentDirectional.topStart,
                  end: AlignmentDirectional.bottomEnd,
                  colors: [Colors.blue.shade300, Colors.blue.shade700],
                ),
              ),
              currentAccountPicture: CircleAvatar(),
              currentAccountPictureSize: Size(75, 75),
              otherAccountsPictures: [
                CircleAvatar(),
                CircleAvatar(),
                CircleAvatar(),
              ],
              accountName: Text('ASEEL'),
              accountEmail: Text('zdaseel970@gmail.com'),
            ),
            ListTile(
              onTap: () {
                Navigator.pop(context);
                Future.delayed(Duration(milliseconds: 500),(){
                  Navigator.pushNamed(context, '/info_screen');
                });
              },
              leading: Icon(Icons.info),
              title: Text('Info'),
              subtitle: Text('Info About App'),
              trailing: Icon(Icons.arrow_forward_ios, size: 18),
            ),
            ListTile(
              onTap: () {
                Navigator.pop(context);
                Future.delayed(Duration(milliseconds: 500),(){
                  Navigator.pushNamed(context,'/faqs_screen');
                });
              },
              leading: Icon(Icons.question_answer),
              title: Text('FAQs'),
              subtitle: Text('Frequently Asked Questions'),
              trailing: Icon(Icons.arrow_forward_ios, size: 18),
            ),
            Divider(
              thickness: 1,
              indent: 35,
              endIndent: 35,
              color: Colors.grey.shade500,
            ),
            ListTile(
              onTap: () {
                Navigator.pop(context);
                Future.delayed(Duration(milliseconds: 700),(){
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/login_screen',
                        (route) => false,
                  );
                });
              },
              leading: Icon(Icons.login_outlined),
              title: Text('Logout'),
              subtitle: Text('Waiting Your Return'),
              trailing: Icon(Icons.arrow_forward_ios, size: 18),
            ),
          ],
        ),
      ),
      body: _bnScreens[_currentIndex].widget,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        elevation: 10,
        selectedFontSize: 14,
        unselectedFontSize: 12,
        selectedItemColor: Colors.blue,
        selectedIconTheme: IconThemeData(color: Colors.blue.shade700),
        selectedLabelStyle: TextStyle(letterSpacing: 1.3),
        unselectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w400,
          letterSpacing: 1,
        ),
        onTap: (value) {
          setState(() {
            _currentIndex = value;
          });
        },
        currentIndex: _currentIndex,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border_outlined),
            activeIcon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.article_outlined),
            activeIcon: Icon(Icons.article),
            label: 'Articles',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            activeIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
