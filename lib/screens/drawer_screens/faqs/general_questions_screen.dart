import 'package:flutter/material.dart';

class GeneralQuestionsScreen extends StatelessWidget {
  const GeneralQuestionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: 10,
      itemBuilder: (context, index) {
        return ListTile(
          leading: Icon(Icons.question_answer),
          title: Text('General Question $index'),
          subtitle: Text('Answer $index'),
        );
      },
    );
  }
}
