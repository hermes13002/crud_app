import 'package:crud_app/controllers/item_controller.dart';
import 'package:crud_app/models/item_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class AddEditScreen extends StatefulWidget {
  final Item? item;

  const AddEditScreen({super.key, this.item});

  @override
  State<AddEditScreen> createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  // find the item controller that has been initialized
  final ItemController itemController = Get.find();
  
  late final TextEditingController _textController;

  // getter to know if we are editing
  bool get isEditing => widget.item != null;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(
      text: isEditing ? widget.item!.content : '',
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  // save item method or logic
  void _saveItem() {
    final content = _textController.text.trim();

    if (content.isEmpty) {
      Get.snackbar(
        'Error',
        'Content cannot be empty',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
      return;
    }

    // check if editing and create a new item object with the updated content, else add new item
    if (isEditing) {
      final updatedItem = widget.item!.copyWith(content: content);
      itemController.updateItem(updatedItem);
    } else {
      itemController.addItem(content);
    }

    // then go back to HomeScreen
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Item' : 'Add Item', style: GoogleFonts.poppins(),),  // set title based on add or edit mode
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _saveItem,
        child: const Icon(Icons.save),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _textController,
              autofocus: true,
              maxLines: null,
              minLines: 5,
              keyboardType: TextInputType.multiline,
              textInputAction: TextInputAction.newline,
              style: GoogleFonts.poppins(),
              decoration: InputDecoration(
                labelText: 'Item Content',
                labelStyle: GoogleFonts.poppins(),
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}