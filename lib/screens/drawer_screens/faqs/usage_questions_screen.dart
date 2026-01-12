import 'package:flutter/material.dart';

class UsageQuestionsScreen extends StatelessWidget {
  const UsageQuestionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: 10,
      itemBuilder: (context, index) {
        return ListTile(
          leading: Icon(Icons.question_answer),
          title: Text('Usage Question $index'),
          subtitle: Text('Answer $index'),
        );
      },
    );
  }
}
