import 'package:flutter/material.dart';
import 'package:flutter_winter2/widgets/my_app_bar.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: MyAppBar(title: 'Home', height: 150),
      body: Column(children: [MyAppBar(title: 'Home',)]),
    );
  }
}
