import 'package:elancer_ui_app2/screens/drawer_screens/faqs/general_questions_screen.dart';
import 'package:elancer_ui_app2/screens/drawer_screens/faqs/usage_questions_screen.dart';
import 'package:flutter/material.dart';

class FaqsScreen extends StatefulWidget {
  const FaqsScreen({super.key});

  @override
  State<FaqsScreen> createState() => _FaqsScreenState();
}

class _FaqsScreenState extends State<FaqsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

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
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Colors.blue,
        title: Text(
          'FAQs',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        bottom: TabBar(
          // isScrollable: true,
          padding: EdgeInsets.zero,
          onTap: (int selectedTabIndex) {
            print('Tab Index: $selectedTabIndex');
          },
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white,
          labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          unselectedLabelStyle: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 16,
          ),
          indicatorColor: Colors.orange,
          // indicatorSize: TabBarIndicatorSize.tab,
          indicatorWeight: 3,
          // indicator: BoxDecoration(
          //   color: Color(0xFFFAFAFA),
          //   border: Border.all(
          //     color: Color(0xFF586BCA).withAlpha(64),
          //     width: 3,
          //   ),
          //   borderRadius: BorderRadius.only(
          //     topLeft: Radius.circular(10),
          //     topRight: Radius.circular(10)
          //   )
          // ),
          controller: _tabController,
          tabs: [
            Tab(text: 'General'),
            Tab(text: 'Usage'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          GeneralQuestionsScreen(),
          UsageQuestionsScreen(),
        ],
      ),
    );
  }
}
