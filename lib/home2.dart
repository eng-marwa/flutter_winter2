import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final PageController _controller = PageController();
  int pageIndex = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(physics: NeverScrollableScrollPhysics(),
        onPageChanged: (value) {
          setState(() {
            pageIndex = value;
          });
        },
        controller: _controller,
        children: [
          Container(color: Colors.red),
          Container(color: Colors.green),
          Container(color: Colors.blue),
          Container(color: Colors.grey),
          Container(color: Colors.yellow),
        ],
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FloatingActionButton(
            onPressed: () {
              if (pageIndex > 0) {
                _controller.jumpToPage(pageIndex - 1);
              }
            },
            child: Icon(Icons.arrow_back),
          ),
          FloatingActionButton(
            onPressed: () {
              if (pageIndex < 4) {
                _controller.jumpToPage(pageIndex + 1);
              }
            },
            child: Icon(Icons.arrow_forward),
          ),
        ],
      ),
    );
  }
}
