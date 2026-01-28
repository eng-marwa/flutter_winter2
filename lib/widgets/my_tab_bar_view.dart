import 'package:flutter/material.dart';

import '../constants/app_ui_constants.dart';

class MyTabBarView extends StatelessWidget {
  const MyTabBarView({super.key, required this.controller});

  final TabController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TabBarView(
        controller: controller,
        children: AppUiConstants.tabList.map((e) => e.page).toList(),
      ),
    );
  }
}
