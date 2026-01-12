import 'package:flutter/material.dart';

class ArticleScreen extends StatefulWidget {
  const ArticleScreen({super.key});

  @override
  State<ArticleScreen> createState() => _ArticleScreenState();
}

class _ArticleScreenState extends State<ArticleScreen> {
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      itemBuilder: (context, index) {
        return ListTile(
          leading: Icon(Icons.article),
          title: Text('Article No. $index'),
          subtitle: Text('Details: Article No. $index'),
        );
      },
      separatorBuilder: (context, index) {
        return Divider(
          indent: 20,
          endIndent: 20,
          color: Colors.black,
          thickness: 1,
        );
      },
      itemCount: 10,
    );
  }
}

/*
ListView.builder(
      itemCount: 10,
      itemBuilder: (context, index) {
      return ListTile(
        leading: Icon(Icons.article),
        title: Text('Article No. $index'),
        subtitle: Text('Details: Article No. $index'),
      );
    },);
 */
