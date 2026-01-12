import 'package:elancer_ui_app2/widgets/out_boarding_content.dart';
import 'package:elancer_ui_app2/widgets/out_boarding_indicator.dart';
import 'package:flutter/material.dart';

class OutBoardingScreen extends StatefulWidget {
  const OutBoardingScreen({super.key});

  @override
  State<OutBoardingScreen> createState() => _OutBoardingScreenState();
}

class _OutBoardingScreenState extends State<OutBoardingScreen> {
  late PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Align(
            alignment: AlignmentDirectional.topEnd,
            child: Visibility(
              visible: _currentPage < 2,
              replacement: TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/login_screen');
                },
                child: Text('START', style: TextStyle(color: Colors.blue)),
              ),
              child: TextButton(
                onPressed: () {
                  _pageController.animateToPage(2, duration: Duration(microseconds: 700), curve: Curves.easeInOut);
                },
                child: Text('SKIP', style: TextStyle(color: Colors.blue)),
              ),
            ),
          ),
          ConstrainedBox(
            constraints: BoxConstraints(
              minWidth: 0,
              maxWidth: double.infinity,
              minHeight: 0,
              maxHeight: 500,
            ),
            child: PageView(
              controller: _pageController,
              scrollDirection: Axis.horizontal,
              onPageChanged: (value) {
                setState(() {
                  _currentPage = value;
                });
                print('Current Page: $value');
              },
              children: [
                OutBoardingContent(
                  title: 'What is Lorem Ipsum?',
                  description:
                      'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s.',
                ),
                OutBoardingContent(
                  title: 'Why do we use it?',
                  description:
                      'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout.',
                ),
                OutBoardingContent(
                  title: 'Where does it come from?',
                  description:
                      'Contrary to popular belief, Lorem Ipsum is not simply random text.',
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                color: _currentPage == 0 ? Colors.grey.shade700 : Colors.black,
                onPressed: () {
                  _pageController.previousPage(
                    duration: Duration(microseconds: 700),
                    curve: Curves.easeInOut,
                  );
                },
                icon: Icon(Icons.arrow_back_ios),
              ),
              Visibility(
                visible: _currentPage < 2,
                maintainAnimation: true,
                maintainState: true,
                maintainSize: true,
                child: IconButton(
                  onPressed: () {
                    _pageController.nextPage(
                      duration: Duration(microseconds: 700),
                      curve: Curves.easeInOut,
                    );
                  },
                  icon: Icon(Icons.arrow_forward_ios),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              OutBoardingInicator(marginInd: 5, selected: _currentPage == 0),
              OutBoardingInicator(marginInd: 5, selected: _currentPage == 1),
              OutBoardingInicator(selected: _currentPage == 2),
            ],
          ),
          SizedBox(height: 20),
          Visibility(
            visible: _currentPage == 2,
            maintainSize: true,
            maintainState: true,
            maintainAnimation: true,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/login_screen');
                },
                child: Text('START', style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  minimumSize: Size(double.infinity, 50),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
