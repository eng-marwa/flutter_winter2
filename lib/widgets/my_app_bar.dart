import 'package:flutter/material.dart';

class MyAppBar extends StatelessWidget {
  const MyAppBar({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          height: MediaQuery.of(context).size.height * 0.15,
          alignment: Alignment.center,
          color: Colors.red[800],
          child: Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        Positioned(
          top: 100,
          left: 20,
          right: 20,
          child: AppBar(
            primary: false,
            backgroundColor: Colors.white,
            leading: Icon(Icons.menu, color: Colors.red[800]),
            title: TextField(
              decoration: InputDecoration(
                contentPadding: EdgeInsets.zero,
                hintText: 'Search...',
                hintStyle: TextStyle(color: Colors.grey),
                border: InputBorder.none,
              ),
            ),
            actions: [
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.search, color: Colors.red[800]),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.notifications, color: Colors.red[800]),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
