import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(Screen1());
}

class Screen1 extends StatelessWidget {
  Screen1({super.key});

  final List<String> filters = [
    "All",
    "Unread",
    "Groups",
    "Friends",
    "College",
    "Family",
    "Community",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: CupertinoColors.activeGreen,
        title: Text(
          "WhatsApp",
          style: TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Icon(Icons.search, color: Colors.white),
          Padding(padding: EdgeInsets.all(15)),
          Icon(Icons.menu, color: Colors.white),
          Padding(padding: EdgeInsets.all(5)),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 50,
            // width: 300,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: filters.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.all(10),
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    filters[index],
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 15,
              itemBuilder: (context, index) {
                return const ListTile(
                  leading: CircleAvatar(child: Text("K")),
                  title: Text(
                    "karim elsenosy",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    "Hello kemooo",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 8,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  trailing: Text("1:30 PM"),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
