import 'package:flutter/material.dart';
import 'package:flutter_winter2/constants/app_ui_constants.dart';

class MyTabBar extends StatelessWidget {
  const MyTabBar({super.key, required this.controller});

  final TabController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(20),
      ),
      child: TabBar(
        dividerColor: Colors.transparent,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.green[800],
        ),
        unselectedLabelColor: Colors.black,
        labelColor: Colors.white,
        controller: controller,
        tabs:
            AppUiConstants.tabList
                .map(
                  (e) => Tab(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(e.icon),
                        SizedBox(width: 8),
                        Text(e.title),
                      ],
                    ),
                  ),
                )
                .toList(),
      ),
    );
  }
}

/*
Stateful lifecycle
1- createState
2- initState
3- build
4- deactivate
5- dispose
 */
