import 'package:flutter/material.dart';

class OutBoardingInicator extends StatelessWidget {

  final double marginInd;
  final bool selected;

  OutBoardingInicator({required this.selected, this.marginInd = 0});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsetsDirectional.only(end: marginInd),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: selected? Colors.blue: Colors.grey.shade500,
      ),
      height: 10,
      width: 20,
    );
  }
}
