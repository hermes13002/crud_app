
import 'package:crud_app/controllers/item_controller.dart';
import 'package:crud_app/controllers/theme_controller.dart';
import 'package:crud_app/views/add_edit_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final ItemController itemController = Get.find();
  final ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Item List', style: GoogleFonts.poppins(),),
        actions: [
          Obx(() {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                children: [
                  Icon(
                    themeController.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                    size: 20,
                    color: themeController.isDarkMode ? Colors.indigo : Colors.amber,
                  ),
                  Transform.scale(
                    scale: 0.8,
                    child: Switch(
                      value: themeController.isDarkMode,
                      onChanged: (value) {
                        themeController.toggleTheme();
                      },
                      activeColor: Colors.indigo,
                      activeTrackColor: Colors.indigo.shade200,
                      inactiveThumbColor: Colors.amber,
                      inactiveTrackColor: Colors.amber.shade200,
                      trackOutlineColor: WidgetStatePropertyAll(Colors.transparent),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
      // Floating Action Button to add item
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Get.to(() => const AddEditScreen());
        },
      ),
      body: Obx(() {
        if (itemController.items.isEmpty) {
          return Center(
            child: Text(
              'No items yet. Tap + button to add one!',
              style: GoogleFonts.poppins(fontSize: 18, color: Colors.grey),
            ),
          );
        }
        return ListView.builder(
          itemCount: itemController.items.length,
          itemBuilder: (context, index) {
            final item = itemController.items[index];

            // swipe to delete
            return Dismissible(
              key: Key(item.id),
              direction: DismissDirection.startToEnd,
              onDismissed: (direction) {
                itemController.deleteItem(item.id); // delete the item
                
                Get.snackbar(
                  'Item Deleted',
                  '"${item.content}" was removed.',
                  snackPosition: SnackPosition.TOP,
                );
              },
              background: Container(
                color: Colors.red,
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: const Icon(Icons.delete, color: Colors.white),
              ),
              child: Card(
                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: ListTile(
                  title: Text(item.content),
                  onTap: () {
                    // navigate to AddEditScreen for editing
                    Get.to(() => AddEditScreen(item: item));
                  },
                ),
              ),
            );
          },
        );
      }),
    );
  }
}