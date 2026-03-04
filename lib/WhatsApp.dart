import 'dart:developer';

import 'package:flutter/material.dart';

class WhatsApp extends StatelessWidget {
  WhatsApp({super.key});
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
        actionsPadding: EdgeInsets.symmetric(horizontal: 20),
        backgroundColor: Color(0xff075E55),
        title: Text(
          "WhatsApp",
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        actions: [
          Icon(Icons.search, color: Colors.white, size: 25),
          SizedBox(width: 15),
          Icon(Icons.more_vert, color: Colors.white, size: 25),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          log("Add new chat");
        },
        backgroundColor: Color(0xff25D366),
        child: Icon(Icons.message, color: Colors.white, size: 25),
      ),
      body: ListView(
        children: [
          SizedBox(height: 15),
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: filters.length,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Container(
                  padding: EdgeInsets.all(8),
                  alignment: Alignment.center,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Text(
                    filters[index],
                    style: TextStyle(
                      color: Colors.grey[800],
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: 30,
            itemBuilder: (context, index) => ListTile(
              leading: CircleAvatar(
                radius: 25,
                backgroundImage: AssetImage("assets/images/1.jpg"),
              ),
              title: Text("Ahmed Mohammed"),
              subtitle: Text("السلام عليكم. ازيك يا هندسة"),
              trailing: Text("12:30 PM"),
            ),
          ),
        ],
      ),
    );
  }
}
