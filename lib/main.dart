import 'package:crud_app/controllers/item_controller.dart';
import 'package:crud_app/controllers/theme_controller.dart';
import 'package:crud_app/views/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  // initializing controllers
  final ThemeController themeController = Get.put(ThemeController());
  final ItemController itemController = Get.put(ItemController());

  @override
  Widget build(BuildContext context) {
    // wrapping GetMaterialApp in an Obx to listen for theme changes
    return Obx(() {
      return GetMaterialApp(
        title: 'Flutter Assessment',
        theme: ThemeData.light(useMaterial3: true),
        darkTheme: ThemeData.dark(useMaterial3: true),
        themeMode: themeController.theme,
        home: HomeScreen(),
        debugShowCheckedModeBanner: false,
      );
    });
  }
}