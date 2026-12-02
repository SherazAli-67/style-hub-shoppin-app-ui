import 'package:flutter/material.dart';
import 'package:style_hub/constants/string_const.dart';
import 'package:style_hub/routing/router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: StringConst.appTitle,
      theme: ThemeData(
        brightness: .light,
        fontFamily: StringConst.appFontFamily,
      ),
      builder: (ctx, child) => child!,
      routerConfig: router,
    );
  }
}
