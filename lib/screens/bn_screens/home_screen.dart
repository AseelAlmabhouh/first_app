import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      clipBehavior: Clip.antiAlias,
      padding: EdgeInsets.symmetric(vertical: 20),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Most Selling',
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text('View All', style: TextStyle(color: Colors.black)),
              ),
            ],
          ),
        ),
        ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: 252,
            minWidth: double.infinity,
          ),
          child: GridView.builder(
            padding: EdgeInsets.symmetric(horizontal: 20),
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1,
              mainAxisSpacing: 19,
              childAspectRatio: 212 / 141,
            ),
            itemBuilder: (context, index) {
              return Card(elevation: 5);
            },
          ),
        ),
        SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Most Selling',
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text('View All', style: TextStyle(color: Colors.black)),
              ),
            ],
          ),
        ),
        ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: 252,
            minWidth: double.infinity,
          ),
          child: GridView.builder(
            padding: EdgeInsets.symmetric(horizontal: 20),
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1,
              mainAxisSpacing: 19,
              childAspectRatio: 212 / 141,
            ),
            itemBuilder: (context, index) {
              return Card(elevation: 5);
            },
          ),
        ),
        SizedBox(height: 20),
        ListView.builder(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: 10,
          itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(Icons.person),
            title: Text('Title'),
            subtitle: Text('SubTitle'),
          );
        },)
      ],
    );
  }
}

/*
ListView(
      scrollDirection: Axis.vertical,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      children: [
        ListTile(
          leading: Icon(Icons.person),
          title: Text('Title'),
          subtitle: Text('SubTitle'),
        ),
        ListTile(
          leading: Icon(Icons.person),
          title: Text('Title'),
          subtitle: Text('SubTitle'),
        ),
        ListTile(
          leading: Icon(Icons.person),
          title: Text('Title'),
          subtitle: Text('SubTitle'),
        ),
      ],
    )
 */
