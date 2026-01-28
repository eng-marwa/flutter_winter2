import 'package:flutter/material.dart';
import 'package:flutter_winter2/widgets/my_tab_bar.dart';

import 'constants/app_ui_constants.dart';
import 'widgets/my_tab_bar_view.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage>
    with SingleTickerProviderStateMixin {
  TabController? _controller;

  @override
  void initState() {
    _controller = TabController(
      length: AppUiConstants.tabList.length,
      vsync: this,
    );
    super.initState();
  }

  @override
  void dispose() {
    _controller!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            MyTabBar(controller: _controller!),
            Expanded(child: MyTabBarView(controller: _controller!)),
          ],
        ),
      ),
    );
  }
}
