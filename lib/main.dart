import 'package:flutter/material.dart';
import 'package:flutter_states_app/pages/page1_page.dart';
import 'package:flutter_states_app/pages/page2_page.dart';
import 'package:get/get_navigation/get_navigation.dart';

void main() => runApp(MainApp());

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Material App',
      initialRoute: 'page1',
      routes: {'page1': (_) => Page1Page(), 'page2': (_) => Page2Page()},
    );
  }
}
