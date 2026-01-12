import 'package:elancer_ui_app2/screens/drawer_screens/faqs/general_questions_screen.dart';
import 'package:elancer_ui_app2/screens/drawer_screens/faqs/usage_questions_screen.dart';
import 'package:flutter/material.dart';

class InfoScreen extends StatefulWidget {
  const InfoScreen({super.key});

  @override
  State<InfoScreen> createState() => _InfoScreenState();
}

class _InfoScreenState extends State<InfoScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedIndex = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          'Info',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 24,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: ListView(
          children: [
            CircleAvatar(radius: 50, backgroundColor: Colors.blue),
            SizedBox(height: 20),
            TabBar(
              onTap: (int value) {
                setState(() {
                  _selectedIndex = value;
                });
              },
              indicatorColor: Colors.blue,
              labelStyle: TextStyle(color: Colors.black),
              controller: _tabController,
              tabs: [
                Tab(text: 'App'),
                Tab(text: 'Company'),
              ],
            ),
            IndexedStack(
              index: _selectedIndex,
              children: [
                Visibility(
                  visible: _selectedIndex == 0,
                  child: ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: 20,
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: Icon(Icons.question_answer),
                        title: Text('App Question $index'),
                        subtitle: Text('Answer $index'),
                      );
                    },
                  ),
                ),
                Visibility(
                  visible: _selectedIndex == 1,
                  child: ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: Icon(Icons.question_answer),
                        title: Text('Company Question $index'),
                        subtitle: Text('Answer $index'),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/*
body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        child: Column(
          children: [
            CircleAvatar(radius: 50, backgroundColor: Colors.blue),
            SizedBox(height: 20),
            TabBar(
              indicatorColor: Colors.blue,
              labelStyle: TextStyle(color: Colors.black),
              controller: _tabController,
              tabs: [
                Tab(text: 'App'),
                Tab(text: 'Company'),
              ],
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  GeneralQuestionsScreen(),
                  UsageQuestionsScreen()
                ],
              ),
            ),
          ],
        ),
      ),
 */
