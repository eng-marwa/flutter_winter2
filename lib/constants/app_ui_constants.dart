import 'package:flutter/material.dart';
import 'package:flutter_winter2/ui_model/tab_ui_model.dart';

import '../pages/chat_page.dart';
import '../pages/group_page.dart';

class AppUiConstants {
  AppUiConstants._();

  static final List<TabUiModel> tabList = [
    TabUiModel(title: 'Group', icon: Icons.group, page: GroupPage()),
    TabUiModel(title: 'Chat', icon: Icons.chat, page: ChatPage()),
  ];
}
